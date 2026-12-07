import 'package:drift/drift.dart';
import 'package:image_picker/image_picker.dart';

import '../models/agendamento.dart';
import '../models/cidadao.dart';
import '../models/documento.dart';
import '../models/solicitacao.dart';
import 'base_sincronizacao.dart';
import 'id_local.dart';
import 'repositorio_agendamentos.dart';
import 'repositorio_contas.dart';
import 'repositorio_documentos.dart';
import 'repositorio_solicitacoes.dart';

part 'banco_local.g.dart';

@DataClassName('ContaRegistrada')
class Contas extends Table {
  TextColumn get id => text()();
  TextColumn get nome => text()();
  TextColumn get cpf => text().unique()();
  TextColumn get telefone => text()();
  TextColumn get email => text().unique()();
  TextColumn get perfil => text()();
  TextColumn get sal => text()();
  TextColumn get hash => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('DocumentoRegistrado')
class Documentos extends Table {
  IntColumn get ordem => integer().autoIncrement()();
  TextColumn get id => text().unique()();
  TextColumn get cidadaoId => text()();
  TextColumn get tipo => textEnum<TipoDocumento>()();
  TextColumn get nome => text()();
  TextColumn get caminho => text()();
  TextColumn get mimeType => text().nullable()();
}

@DataClassName('PedidoRegistrado')
class Pedidos extends Table {
  TextColumn get id => text()();
  TextColumn get cidadaoId => text()();
  TextColumn get envolvidoId => text().nullable()();
  TextColumn get tipoServico => text()();
  TextColumn get status => text()();
  TextColumn get rgId => text().nullable()();
  TextColumn get documentoId => text().nullable()();
  IntColumn get criadoEm => integer()();
  IntColumn get atualizadoEm => integer()();
  BoolColumn get excluido => boolean()();
  BoolColumn get sincronizado => boolean()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('AgendamentoRegistrado')
class Agendamentos extends Table {
  IntColumn get ordem => integer().autoIncrement()();
  TextColumn get id => text().unique()();
  TextColumn get solicitacaoId => text()();
  IntColumn get dataHora => integer()();
  TextColumn get status => text()();
}

class ConfiguracoesSync extends Table {
  TextColumn get chave => text()();
  TextColumn get valor => text()();

  @override
  Set<Column<Object>> get primaryKey => {chave};
}

@DriftDatabase(
  tables: [Contas, Documentos, Pedidos, Agendamentos, ConfiguracoesSync],
)
class BancoLocal extends _$BancoLocal
    implements
        RepositorioContas,
        RepositorioDocumentos,
        RepositorioSolicitacoes,
        RepositorioAgendamentos,
        BaseSincronizacao {
  BancoLocal(super.executor);

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (migrador, de, para) async {
      if (de < 2) await migrador.createTable(documentos);
      if (de < 3) await migrador.createTable(pedidos);
      if (de < 4) await migrador.createTable(agendamentos);
      if (de < 5) await migrador.createTable(configuracoesSync);
    },
  );

  @override
  Future<ContaArmazenada?> buscarPorEmail(String email) async {
    final conta = await (select(
      contas,
    )..where((campo) => campo.email.equals(email))).getSingleOrNull();
    if (conta == null) return null;

    return (
      cidadao: Cidadao(
        id: conta.id,
        nome: conta.nome,
        cpf: conta.cpf,
        telefone: conta.telefone,
        email: conta.email,
        perfil: conta.perfil,
      ),
      sal: conta.sal,
      hash: conta.hash,
    );
  }

  @override
  Future<String?> cadastrar(ContaArmazenada conta) {
    return transaction(() async {
      final cidadao = conta.cidadao;
      if (await buscarPorEmail(cidadao.email) != null) {
        return 'Já existe uma conta com esse e-mail.';
      }
      final duplicado = await (select(
        contas,
      )..where((campo) => campo.cpf.equals(cidadao.cpf))).getSingleOrNull();
      if (duplicado != null) return 'Já existe um cidadão com esse CPF.';

      await into(contas).insert(
        ContasCompanion.insert(
          id: cidadao.id,
          nome: cidadao.nome,
          cpf: cidadao.cpf,
          telefone: cidadao.telefone,
          email: cidadao.email,
          perfil: cidadao.perfil,
          sal: conta.sal,
          hash: conta.hash,
        ),
      );
      return null;
    });
  }

  @override
  Future<String?> editar(Cidadao cidadao) {
    return transaction(() async {
      final duplicado = await buscarPorEmail(cidadao.email);
      if (duplicado != null && duplicado.cidadao.id != cidadao.id) {
        return 'Já existe uma conta com esse e-mail.';
      }

      final alterados =
          await (update(
            contas,
          )..where((campo) => campo.id.equals(cidadao.id))).write(
            ContasCompanion(
              nome: Value(cidadao.nome),
              telefone: Value(cidadao.telefone),
              email: Value(cidadao.email),
            ),
          );
      return alterados == 0 ? 'Conta não encontrada.' : null;
    });
  }

  @override
  Future<void> excluir(String id) {
    return transaction(() async {
      final emUso =
          await (select(pedidos)
                ..where(
                  (pedido) =>
                      pedido.cidadaoId.equals(id) &
                      pedido.excluido.equals(false),
                )
                ..limit(1))
              .getSingleOrNull();
      if (emUso != null) throw Exception('A conta possui pedidos ativos.');
      await excluirDocumentosDoCidadao(id);
      await (delete(contas)..where((campo) => campo.id.equals(id))).go();
    });
  }

  @override
  Future<List<Documento>> listarDoCidadao(String cidadaoId) async {
    final registros =
        await (select(documentos)
              ..where((campo) => campo.cidadaoId.equals(cidadaoId))
              ..orderBy([(campo) => OrderingTerm.asc(campo.ordem)]))
            .get();
    return registros.map((registro) {
      return Documento(
        id: registro.id,
        cidadaoId: registro.cidadaoId,
        tipo: registro.tipo,
        nome: registro.nome,
        arquivo: XFile(
          registro.caminho,
          name: registro.nome,
          mimeType: registro.mimeType,
        ),
      );
    }).toList();
  }

  @override
  Future<void> salvarDocumento(Documento documento) {
    return transaction(() async {
      final cidadaoId = documento.cidadaoId;
      if (cidadaoId != Cidadao.idDemonstracao) {
        final titular = await (select(
          contas,
        )..where((campo) => campo.id.equals(cidadaoId))).getSingleOrNull();
        if (titular == null) {
          throw Exception('Conta do documento não encontrada.');
        }
      }

      final valoresFoto = DocumentosCompanion(
        nome: Value(documento.nome),
        caminho: Value(documento.arquivo.path),
        mimeType: Value(documento.arquivo.mimeType),
      );
      await into(documentos).insert(
        DocumentosCompanion.insert(
          id: documento.id,
          cidadaoId: cidadaoId,
          tipo: documento.tipo,
          nome: documento.nome,
          caminho: documento.arquivo.path,
          mimeType: Value(documento.arquivo.mimeType),
        ),
        onConflict: DoUpdate(
          (_) => valoresFoto,
          target: [documentos.id],
          where: (registro) => registro.cidadaoId.equals(cidadaoId),
        ),
      );
    });
  }

  @override
  Future<void> excluirDocumento(Documento documento) {
    return transaction(() async {
      final vinculado =
          await (select(pedidos)
                ..where(
                  (pedido) =>
                      pedido.cidadaoId.equals(documento.cidadaoId) &
                      pedido.excluido.equals(false) &
                      (pedido.rgId.equals(documento.id) |
                          pedido.documentoId.equals(documento.id)),
                )
                ..limit(1))
              .getSingleOrNull();
      if (vinculado != null) throw Exception('O documento tem pedidos ativos.');
      await (delete(documentos)..where(
            (campo) =>
                campo.id.equals(documento.id) &
                campo.cidadaoId.equals(documento.cidadaoId),
          ))
          .go();
    });
  }

  @override
  Future<void> excluirDocumentosDoCidadao(String cidadaoId) async {
    await (delete(
      documentos,
    )..where((campo) => campo.cidadaoId.equals(cidadaoId))).go();
  }

  @override
  Future<List<Solicitacao>> listarPedidosDoCidadao(String cidadaoId) async {
    final registros =
        await (select(pedidos)
              ..where((pedido) => pedido.cidadaoId.equals(cidadaoId))
              ..orderBy([(pedido) => OrderingTerm.asc(pedido.criadoEm)]))
            .get();
    return [
      for (final registro in registros)
        Solicitacao(
          id: registro.id,
          cidadaoId: registro.cidadaoId,
          envolvidoId: registro.envolvidoId,
          tipoServico: registro.tipoServico,
          status: registro.status,
          anexos: (rgId: registro.rgId, documentoId: registro.documentoId),
          criadoEm: DateTime.fromMicrosecondsSinceEpoch(registro.criadoEm),
          atualizadoEm: DateTime.fromMicrosecondsSinceEpoch(
            registro.atualizadoEm,
          ),
          excluido: registro.excluido,
          sincronizado: registro.sincronizado,
        ),
    ];
  }

  @override
  Future<void> salvarPedido(Solicitacao solicitacao) {
    return transaction(() async {
      final existente = await (select(
        pedidos,
      )..where((pedido) => pedido.id.equals(solicitacao.id))).getSingleOrNull();
      if (existente != null &&
          (existente.cidadaoId != solicitacao.cidadaoId ||
              existente.status != 'Rascunho' ||
              existente.excluido)) {
        throw Exception('O pedido não está disponível para alteração.');
      }
      if (!solicitacao.excluido) {
        final titular = solicitacao.cidadaoId;
        if (titular != Cidadao.idDemonstracao) {
          final conta = await (select(
            contas,
          )..where((campo) => campo.id.equals(titular))).getSingleOrNull();
          if (conta == null) throw Exception('Conta do pedido não encontrada.');
        }
        await _validarDocumentoDoPedido(
          titular,
          solicitacao.anexos.rgId,
          rg: true,
        );
        await _validarDocumentoDoPedido(
          titular,
          solicitacao.anexos.documentoId,
          rg: false,
        );
      }
      await into(pedidos).insertOnConflictUpdate(
        PedidosCompanion.insert(
          id: solicitacao.id,
          cidadaoId: solicitacao.cidadaoId,
          envolvidoId: Value(solicitacao.envolvidoId),
          tipoServico: solicitacao.tipoServico,
          status: solicitacao.status,
          rgId: Value(solicitacao.anexos.rgId),
          documentoId: Value(solicitacao.anexos.documentoId),
          criadoEm: solicitacao.criadoEm.microsecondsSinceEpoch,
          atualizadoEm: solicitacao.atualizadoEm.microsecondsSinceEpoch,
          excluido: solicitacao.excluido,
          sincronizado: solicitacao.sincronizado,
        ),
      );
    });
  }

  Future<void> _validarDocumentoDoPedido(
    String cidadaoId,
    String? id, {
    required bool rg,
  }) async {
    if (id == null) return;
    final documento =
        await (select(documentos)..where(
              (campo) =>
                  campo.id.equals(id) & campo.cidadaoId.equals(cidadaoId),
            ))
            .getSingleOrNull();
    if (documento == null || (documento.tipo == TipoDocumento.rg) != rg) {
      throw Exception('Documento inválido para o pedido.');
    }
  }

  @override
  Future<List<Agendamento>> listarAgendamentos(Set<String> ids) async {
    if (ids.isEmpty) return [];
    final registros =
        await (select(agendamentos)
              ..where((item) => item.solicitacaoId.isIn(ids))
              ..orderBy([(item) => OrderingTerm.asc(item.ordem)]))
            .get();
    return [
      for (final item in registros)
        Agendamento(
          id: item.id,
          solicitacaoId: item.solicitacaoId,
          dataHora: DateTime.fromMicrosecondsSinceEpoch(item.dataHora),
          status: item.status,
        ),
    ];
  }

  @override
  Future<void> salvarAgendamento(Solicitacao pedido, Agendamento agendamento) {
    return transaction(() async {
      final registro =
          await (select(pedidos)..where(
                (item) =>
                    item.id.equals(pedido.id) &
                    item.cidadaoId.equals(pedido.cidadaoId) &
                    item.tipoServico.equals(Solicitacao.reconhecimentoDeFirma) &
                    item.status.equals('Rascunho') &
                    item.excluido.equals(false),
              ))
              .getSingleOrNull();
      if (registro == null || agendamento.solicitacaoId != pedido.id) {
        throw Exception('O pedido não está disponível para agendamento.');
      }
      if (agendamento.ativo) {
        final outro =
            await (select(agendamentos)
                  ..where(
                    (item) =>
                        item.solicitacaoId.equals(pedido.id) &
                        item.id.equals(agendamento.id).not() &
                        item.status.equals(Agendamento.cancelado).not(),
                  )
                  ..limit(1))
                .getSingleOrNull();
        if (outro != null) {
          throw Exception('O pedido já tem um agendamento ativo.');
        }
      }
      final valores = AgendamentosCompanion(
        dataHora: Value(agendamento.dataHora.microsecondsSinceEpoch),
        status: Value(agendamento.status),
      );
      await into(agendamentos).insert(
        AgendamentosCompanion.insert(
          id: agendamento.id,
          solicitacaoId: pedido.id,
          dataHora: agendamento.dataHora.microsecondsSinceEpoch,
          status: agendamento.status,
        ),
        onConflict: DoUpdate((_) => valores, target: [agendamentos.id]),
      );
    });
  }

  Future<String?> _configuracao(String chave) async {
    final item = await (select(
      configuracoesSync,
    )..where((registro) => registro.chave.equals(chave))).getSingleOrNull();
    return item?.valor;
  }

  Future<void> _gravarConfiguracao(String chave, String valor) async {
    await into(configuracoesSync).insertOnConflictUpdate(
      ConfiguracoesSyncCompanion.insert(chave: chave, valor: valor),
    );
  }

  @override
  Future<String> credencialDaInstalacao() {
    return transaction(() async {
      final existente = await _configuracao('credencial');
      if (existente != null) return existente;
      final credencial = '${gerarIdLocal()}${gerarIdLocal()}'.replaceAll(
        '=',
        '',
      );
      await _gravarConfiguracao('credencial', credencial);
      return credencial;
    });
  }

  @override
  Future<String?> ultimaVersaoSincronizada() => _configuracao('versao');

  @override
  Future<int> reservarRevisao() {
    return transaction(() async {
      final anterior = await _configuracao('revisao');
      final revisao = anterior == null ? 1 : int.parse(anterior) + 1;
      await _gravarConfiguracao('revisao', revisao.toString());
      return revisao;
    });
  }

  @override
  Future<LoteLocal> prepararLote() {
    return transaction(() async {
      final perfis = await (select(
        contas,
      )..orderBy([(c) => OrderingTerm.asc(c.id)])).get();
      final biblioteca = await (select(
        documentos,
      )..orderBy([(d) => OrderingTerm.asc(d.ordem)])).get();
      final solicitacoes = await (select(
        pedidos,
      )..orderBy([(p) => OrderingTerm.asc(p.id)])).get();
      final agenda = await (select(
        agendamentos,
      )..orderBy([(a) => OrderingTerm.asc(a.ordem)])).get();
      return (
        dados: {
          'cidadaos': [
            for (final perfil in perfis)
              {
                'id': perfil.id,
                'nome': perfil.nome,
                'cpf': perfil.cpf,
                'telefone': perfil.telefone,
                'email': perfil.email,
                'perfil': perfil.perfil,
              },
          ],
          'documentos': [
            for (final documento in biblioteca)
              {
                'id': documento.id,
                'cidadaoId': documento.cidadaoId,
                'tipo': documento.tipo.name,
                'nome': documento.nome,
                'mimeType': documento.mimeType,
              },
          ],
          'pedidos': [
            for (final pedido in solicitacoes)
              pedido.toJson()
                ..remove('sincronizado')
                ..remove('status'),
          ],
          'agendamentos': [
            for (final horario in agenda) horario.toJson()..remove('ordem'),
          ],
        },
        arquivos: {
          for (final documento in biblioteca) documento.id: documento.caminho,
        },
        versoesPedidos: {
          for (final pedido in solicitacoes) pedido.id: pedido.atualizadoEm,
        },
      );
    });
  }

  @override
  Future<Map<String, String>> confirmarSincronizacao({
    String? versao,
    required Map<String, int> versoesPedidos,
    required Map<String, String> statusRemotos,
  }) {
    return transaction(() async {
      if (versao != null) {
        for (final entrada in versoesPedidos.entries) {
          await (update(pedidos)..where(
                (pedido) =>
                    pedido.id.equals(entrada.key) &
                    pedido.atualizadoEm.equals(entrada.value),
              ))
              .write(const PedidosCompanion(sincronizado: Value(true)));
        }
        await _gravarConfiguracao('versao', versao);
      }
      final alterados = <String, String>{};
      for (final entrada in statusRemotos.entries) {
        final total =
            await (update(pedidos)..where(
                  (pedido) =>
                      pedido.id.equals(entrada.key) &
                      pedido.excluido.equals(false) &
                      pedido.status.equals(entrada.value).not(),
                ))
                .write(PedidosCompanion(status: Value(entrada.value)));
        if (total > 0) alterados[entrada.key] = entrada.value;
      }
      return alterados;
    });
  }
}
