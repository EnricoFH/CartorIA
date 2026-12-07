import '../models/solicitacao.dart';

abstract class SolicitacaoState {}

class SolicitacaoInicial extends SolicitacaoState {}

class SolicitacaoCarregando extends SolicitacaoState {}

class SolicitacaoCarregada extends SolicitacaoState {
  final List<Solicitacao> solicitacoes;

  SolicitacaoCarregada(this.solicitacoes);
}

class SolicitacaoErro extends SolicitacaoState {
  final String mensagem;

  SolicitacaoErro(this.mensagem);
}