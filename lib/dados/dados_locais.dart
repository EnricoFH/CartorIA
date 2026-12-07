import 'repositorio_agendamentos.dart';
import 'repositorio_contas.dart';
import 'repositorio_documentos.dart';
import 'repositorio_solicitacoes.dart';
import 'sincronizador.dart';

class DadosLocais {
  const DadosLocais({
    required this.contas,
    required this.documentos,
    required this.solicitacoes,
    required this.agendamentos,
    this.sincronizador,
  });

  final RepositorioContas contas;
  final RepositorioDocumentos documentos;
  final RepositorioSolicitacoes solicitacoes;
  final RepositorioAgendamentos agendamentos;
  final Sincronizador? sincronizador;

  Future<void> close() async {
    await sincronizador?.close();
    await contas.close();
  }
}

DadosLocais criarDadosLocais() => DadosLocais(
  contas: RepositorioContasEmMemoria(),
  documentos: RepositorioDocumentosEmMemoria(),
  solicitacoes: RepositorioSolicitacoesEmMemoria(),
  agendamentos: RepositorioAgendamentosEmMemoria(),
);
