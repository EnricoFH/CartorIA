import 'package:flutter_bloc/flutter_bloc.dart';

import '../dados/id_local.dart';
import '../dados/repositorio_agendamentos.dart';
import '../models/agendamento.dart';
import '../models/solicitacao.dart';

class AgendamentoCubit extends Cubit<List<Agendamento>> {
  AgendamentoCubit([RepositorioAgendamentos? repositorio])
    : _repositorio = repositorio ?? RepositorioAgendamentosEmMemoria(),
      super(const []);

  final RepositorioAgendamentos _repositorio;
  int _versaoSessao = 0;

  Future<void> carregar(Set<String> pedidoIds) async {
    final versao = ++_versaoSessao;
    emit(const []);
    if (pedidoIds.isEmpty) return;
    final agendamentos = await _repositorio.listarAgendamentos(pedidoIds);
    if (!isClosed && versao == _versaoSessao) {
      emit(List.unmodifiable(agendamentos));
    }
  }

  Agendamento? doPedido(String solicitacaoId) {
    for (final agendamento in state.reversed) {
      if (agendamento.solicitacaoId == solicitacaoId) return agendamento;
    }
    return null;
  }

  Future<String?> agendar(Solicitacao solicitacao, DateTime dataHora) async {
    if (!solicitacao.permiteAgendar) {
      return 'Este pedido não permite agendamento.';
    }
    if (doPedido(solicitacao.id)?.ativo == true) {
      return 'Este pedido já tem um agendamento.';
    }
    if (!dataHora.isAfter(DateTime.now())) {
      return 'Escolha uma data e um horário futuros.';
    }

    final agendamento = Agendamento(
      id: gerarIdLocal(),
      solicitacaoId: solicitacao.id,
      dataHora: dataHora,
    );
    return _atualizar(solicitacao, agendamento);
  }

  Future<String?> reagendar(Solicitacao solicitacao, DateTime dataHora) async {
    final atual = doPedido(solicitacao.id);
    if (!solicitacao.permiteAgendar || atual == null || !atual.ativo) {
      return 'Este pedido não tem um agendamento que possa ser alterado.';
    }
    if (!dataHora.isAfter(DateTime.now())) {
      return 'Escolha uma data e um horário futuros.';
    }

    return _atualizar(
      solicitacao,
      atual.copyWith(dataHora: dataHora, status: Agendamento.pendente),
    );
  }

  Future<String?> cancelar(Solicitacao solicitacao) async {
    final atual = doPedido(solicitacao.id);
    if (!solicitacao.permiteAgendar || atual == null || !atual.ativo) {
      return 'Este pedido não tem um agendamento ativo para cancelar.';
    }

    return _atualizar(
      solicitacao,
      atual.copyWith(status: Agendamento.cancelado),
    );
  }

  Future<String?> _atualizar(Solicitacao pedido, Agendamento atualizado) async {
    final versao = _versaoSessao;
    try {
      await _repositorio.salvarAgendamento(pedido, atualizado);
      if (isClosed || versao != _versaoSessao) return null;
      final agenda = [...state];
      final indice = agenda.indexWhere((item) => item.id == atualizado.id);
      if (indice == -1) {
        agenda.add(atualizado);
      } else {
        agenda[indice] = atualizado;
      }
      emit(List.unmodifiable(agenda));
      return null;
    } on Exception {
      return 'Não foi possível gravar o agendamento.';
    }
  }

  void removerDoPedido(String solicitacaoId) {
    if (doPedido(solicitacaoId) == null) return;
    emit(
      List.unmodifiable(
        state.where(
          (agendamento) => agendamento.solicitacaoId != solicitacaoId,
        ),
      ),
    );
  }
}
