import '../models/agendamento.dart';
import '../models/solicitacao.dart';

abstract interface class RepositorioAgendamentos {
  Future<List<Agendamento>> listarAgendamentos(Set<String> pedidoIds);
  Future<void> salvarAgendamento(Solicitacao pedido, Agendamento agendamento);
}

class RepositorioAgendamentosEmMemoria implements RepositorioAgendamentos {
  final _agenda = <String, Agendamento>{};

  @override
  Future<List<Agendamento>> listarAgendamentos(Set<String> pedidoIds) async {
    return _agenda.values
        .where((item) => pedidoIds.contains(item.solicitacaoId))
        .toList();
  }

  @override
  Future<void> salvarAgendamento(
    Solicitacao pedido,
    Agendamento agendamento,
  ) async {
    _agenda[agendamento.id] = agendamento;
  }
}
