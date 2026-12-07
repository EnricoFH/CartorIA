"""Verifica o contrato HTTP contra uma API CartorIA de teste já iniciada."""

import json
import os
import secrets
import time
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen


BASE = os.getenv("CARTORIA_TESTE_URL", "http://127.0.0.1:8000")


def chamar(path, metodo="GET", token=None, dados=None):
    headers = {"Content-Type": "application/json"}
    if token:
        headers["Authorization"] = f"Bearer {token}"
    corpo = json.dumps(dados).encode() if dados is not None else None
    try:
        with urlopen(Request(BASE + path, corpo, headers, method=metodo), timeout=5) as resposta:
            return resposta.status, json.load(resposta)
    except HTTPError as erro:
        return erro.code, json.load(erro)


def testar():
    for _ in range(20):
        try:
            if chamar("/health") == (200, {"ok": True}):
                break
        except (URLError, TimeoutError):
            pass
        time.sleep(1)
    else:
        raise RuntimeError("A API de teste não respondeu.")

    instalacao, outra = secrets.token_urlsafe(33), secrets.token_urlsafe(33)
    pedido = secrets.token_urlsafe(16)
    lote = {
        "revisao": 1,
        "cidadaos": [],
        "documentos": [{
            "id": "rg", "cidadaoId": "admin", "tipo": "rg",
            "nome": "teste.png", "mimeType": "image/png",
        }],
        "imagens": {"rg": "AQI="},
        "pedidos": [{
            "id": pedido, "cidadaoId": "admin", "tipoServico": "Reconhecimento de firma",
            "rgId": "rg", "criadoEm": 1, "atualizadoEm": 1, "excluido": False,
        }],
        "agendamentos": [{
            "id": "agenda", "solicitacaoId": pedido, "dataHora": 2,
            "status": "Pendente de confirmação",
        }],
    }
    assert chamar("/sync", token=instalacao)[0] == 404
    resposta = chamar("/sync", "PUT", instalacao, lote)
    assert resposta == (200, {"status": {}}), resposta
    assert chamar("/sync", token=outra)[0] == 404
    rota = f"/pedidos/{pedido}/status"
    assert chamar(rota, "PATCH", outra, {"status": "Em análise"})[0] == 403
    assert chamar(
        rota, "PATCH", os.environ["CARTORIA_ADMIN_TOKEN"], {"status": "Em análise"}
    ) == (200, {"status": "Em análise"})
    assert chamar("/sync", token=instalacao) == (200, {"status": {pedido: "Em análise"}})
    assert chamar("/sync", "PUT", instalacao, lote)[0] == 409
    lote["revisao"] = 2
    assert chamar("/sync", "PUT", instalacao, lote) == (200, {"status": {pedido: "Em análise"}})
    lote["pedidos"][0].update(excluido=True, atualizadoEm=2)
    lote["revisao"] = 3
    assert chamar("/sync", "PUT", instalacao, lote)[0] == 200
    assert chamar(
        rota, "PATCH", os.environ["CARTORIA_ADMIN_TOKEN"], {"status": "Aprovado"}
    )[0] == 404
    print("API validada: envio, isolamento, status do servidor e exclusão lógica.")


if __name__ == "__main__":
    testar()
