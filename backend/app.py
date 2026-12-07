import base64
import binascii
from contextlib import asynccontextmanager
import hashlib
import hmac
import os
import re
from typing import Annotated, Literal

import psycopg
from fastapi import Depends, FastAPI, Header, HTTPException, Request
from pydantic import BaseModel, ConfigDict, Field, ValidationError
from psycopg.types.json import Jsonb
from starlette.concurrency import run_in_threadpool


def conexao():
    return psycopg.connect(os.getenv("DATABASE_URL", ""), connect_timeout=5)


@asynccontextmanager
async def iniciar(_app):
    with conexao() as banco:
        banco.execute("""
            CREATE TABLE IF NOT EXISTS cartoria_instalacoes (
                id text PRIMARY KEY,
                dados jsonb NOT NULL,
                status jsonb NOT NULL DEFAULT '{}'::jsonb,
                revisao bigint NOT NULL DEFAULT 0,
                atualizado_em timestamptz NOT NULL DEFAULT now()
            )
        """)
        banco.execute("""
            ALTER TABLE cartoria_instalacoes
            ADD COLUMN IF NOT EXISTS revisao bigint NOT NULL DEFAULT 0
        """)
    yield


app = FastAPI(lifespan=iniciar)
LIMITE_LOTE = 32 * 1024 * 1024


class Registro(BaseModel):
    model_config = ConfigDict(extra="forbid")
    id: str


class Cidadao(Registro):
    nome: str
    cpf: str
    telefone: str
    email: str
    perfil: str


class Documento(Registro):
    cidadaoId: str
    tipo: str
    nome: str
    mimeType: str | None


class Pedido(Registro):
    cidadaoId: str
    envolvidoId: str | None = None
    tipoServico: str
    rgId: str | None = None
    documentoId: str | None = None
    criadoEm: int
    atualizadoEm: int
    excluido: bool


class Agendamento(Registro):
    solicitacaoId: str
    dataHora: int
    status: Literal["Pendente de confirmação", "Cancelado"]


class Lote(BaseModel):
    model_config = ConfigDict(extra="forbid")
    cidadaos: list[Cidadao]
    documentos: list[Documento]
    pedidos: list[Pedido]
    agendamentos: list[Agendamento]
    imagens: dict[str, str]
    revisao: int = Field(gt=0, le=9_223_372_036_854_775_807)


class AlteracaoStatus(BaseModel):
    status: Literal["Rascunho", "Em análise", "Aprovado", "Recusado"]


def identificar_instalacao(authorization: Annotated[str | None, Header()] = None):
    credencial = authorization or ""
    if not re.fullmatch(r"Bearer [A-Za-z0-9_-]{44}", credencial):
        raise HTTPException(401, "Credencial da instalação inválida.")
    return hashlib.sha256(credencial[7:].encode()).hexdigest()


Instalacao = Annotated[str, Depends(identificar_instalacao)]


def exigir_admin(authorization: Annotated[str | None, Header()] = None):
    token = os.getenv("CARTORIA_ADMIN_TOKEN")
    if not token or not hmac.compare_digest(
        (authorization or "").encode(), f"Bearer {token}".encode()
    ):
        raise HTTPException(403, "Acesso restrito.")


def validar_referencias(lote: Lote):
    titulares = {item.id for item in lote.cidadaos} | {"admin"}
    documentos = {item.id: item for item in lote.documentos}
    pedidos = {item.id: item for item in lote.pedidos}
    if (len(documentos) != len(lote.documentos) or len(pedidos) != len(lote.pedidos)
            or len(titulares - {"admin"}) != len(lote.cidadaos)):
        raise HTTPException(422, "Identificadores repetidos no lote.")
    if documentos.keys() != lote.imagens.keys():
        raise HTTPException(422, "Cada documento precisa de uma imagem.")
    for documento in documentos.values():
        if documento.cidadaoId not in titulares:
            raise HTTPException(422, "Documento sem titular.")
        try:
            base64.b64decode(lote.imagens[documento.id], validate=True)
        except (ValueError, binascii.Error):
            raise HTTPException(422, "Imagem inválida.") from None
    for pedido in pedidos.values():
        if pedido.excluido:
            continue
        if pedido.cidadaoId not in titulares:
            raise HTTPException(422, "Pedido sem titular.")
        for id_documento, eh_rg in [(pedido.rgId, True), (pedido.documentoId, False)]:
            if id_documento is None:
                continue
            documento = documentos.get(id_documento)
            if (documento is None or documento.cidadaoId != pedido.cidadaoId
                    or (documento.tipo == "rg") != eh_rg):
                raise HTTPException(422, "Anexo inválido para o pedido.")
    if any(item.solicitacaoId not in pedidos for item in lote.agendamentos):
        raise HTTPException(422, "Agendamento sem pedido.")


def gravar_lote(instalacao, lote):
    validar_referencias(lote)
    with conexao() as banco:
        registro = banco.execute("""
            INSERT INTO cartoria_instalacoes (id, dados, revisao) VALUES (%s, %s, %s)
            ON CONFLICT (id) DO UPDATE
            SET dados = EXCLUDED.dados, revisao = EXCLUDED.revisao, atualizado_em = now()
            WHERE EXCLUDED.revisao > cartoria_instalacoes.revisao
            RETURNING status
        """, (instalacao, Jsonb(lote.model_dump()), lote.revisao)).fetchone()
        if registro is None:
            raise HTTPException(409, "Revisão anterior à armazenada.")
    return {"status": registro[0]}


@app.get("/health")
def saude():
    with conexao() as banco:
        banco.execute("SELECT 1")
    return {"ok": True}


@app.put("/sync")
async def sincronizar(instalacao: Instalacao, request: Request):
    dados = bytearray()
    async for parte in request.stream():
        if len(dados) + len(parte) > LIMITE_LOTE:
            raise HTTPException(413, "Lote maior que 32 MiB.")
        dados.extend(parte)
    try:
        lote = Lote.model_validate_json(dados)
    except ValidationError:
        raise HTTPException(422, "Lote inválido.") from None
    return await run_in_threadpool(gravar_lote, instalacao, lote)


@app.get("/sync")
def consultar_status(instalacao: Instalacao):
    with conexao() as banco:
        registro = banco.execute(
            "SELECT status FROM cartoria_instalacoes WHERE id = %s", (instalacao,)
        ).fetchone()
    if registro is None:
        raise HTTPException(404, "Instalação ainda não sincronizada.")
    return {"status": registro[0]}


@app.patch("/pedidos/{pedido_id}/status", dependencies=[Depends(exigir_admin)])
def alterar_status(pedido_id: str, alteracao: AlteracaoStatus):
    with conexao() as banco:
        registros = banco.execute("""
            SELECT id FROM cartoria_instalacoes WHERE dados->'pedidos' @> %s
            FOR UPDATE
        """, (Jsonb([{"id": pedido_id, "excluido": False}]),)).fetchall()
        if not registros:
            raise HTTPException(404, "Pedido ativo não encontrado.")
        if len(registros) != 1:
            raise HTTPException(409, "Identificador de pedido ambíguo.")
        banco.execute("""
            UPDATE cartoria_instalacoes SET status = status || %s WHERE id = %s
        """, (Jsonb({pedido_id: alteracao.status}), registros[0][0]))
    return {"status": alteracao.status}
