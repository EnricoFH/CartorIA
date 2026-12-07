import '../models/solicitacao.dart';

abstract interface class RepositorioSolicitacoes {
  Future<List<Solicitacao>> listarPedidosDoCidadao(String cidadaoId);
  Future<void> salvarPedido(Solicitacao solicitacao);
}

class RepositorioSolicitacoesEmMemoria implements RepositorioSolicitacoes {
  final _pedidos = <String, Solicitacao>{};

  @override
  Future<List<Solicitacao>> listarPedidosDoCidadao(String cidadaoId) async {
    return _pedidos.values
        .where((pedido) => pedido.cidadaoId == cidadaoId)
        .toList();
  }

  @override
  Future<void> salvarPedido(Solicitacao solicitacao) async {
    _pedidos[solicitacao.id] = solicitacao;
  }
}
