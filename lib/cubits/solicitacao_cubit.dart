import 'package:flutter_bloc/flutter_bloc.dart';

import '../dados/id_local.dart';
import '../dados/repositorio_solicitacoes.dart';
import '../models/documento.dart';
import '../models/solicitacao.dart';
import 'agendamento_cubit.dart';
import 'documento_cubit.dart';
import 'solicitacao_state.dart';

class SolicitacaoCubit extends Cubit<SolicitacaoState> {
  SolicitacaoCubit(this._documentos, this._agendamentos, this._repositorio)
    : super(SolicitacaoInicial());

  final DocumentoCubit _documentos;
  final AgendamentoCubit _agendamentos;
  final RepositorioSolicitacoes _repositorio;
  final List<Solicitacao> _solicitacoes = [];
  String? _cidadaoId;
  bool _gravando = false;

  Future<void> selecionarCidadao(String? id) async {
    _cidadaoId = id;
    _solicitacoes.clear();
    if (id != null) {
      emit(SolicitacaoCarregando());
      final pedidos = await _repositorio.listarPedidosDoCidadao(id);
      if (isClosed || _cidadaoId != id) return;
      _solicitacoes.addAll(pedidos);
    }
    await _agendamentos.carregar({
      for (final pedido in _solicitacoes)
        if (!pedido.excluido) pedido.id,
    });
    if (isClosed || _cidadaoId != id) return;
    listar();
  }

  bool temSolicitacoesAtivas(String cidadaoId) {
    return _solicitacoes.any(
      (pedido) => pedido.cidadaoId == cidadaoId && !pedido.excluido,
    );
  }

  bool documentoEmUso(Documento documento) {
    return _solicitacoes.any(
      (pedido) =>
          !pedido.excluido &&
          pedido.cidadaoId == documento.cidadaoId &&
          (pedido.anexos.rgId == documento.id ||
              pedido.anexos.documentoId == documento.id),
    );
  }

  bool _visivelParaCidadao(Solicitacao pedido) {
    return !pedido.excluido && pedido.cidadaoId == _cidadaoId;
  }

  Solicitacao? _pedidoVisivel(String id) {
    for (final pedido in _solicitacoes) {
      if (pedido.id == id && _visivelParaCidadao(pedido)) return pedido;
    }
    return null;
  }

  Future<String?> agendarAtendimento(String id, DateTime dataHora) =>
      _alterarAgendamento(
        id,
        (pedido) => _agendamentos.agendar(pedido, dataHora),
      );

  Future<String?> reagendarAtendimento(String id, DateTime dataHora) =>
      _alterarAgendamento(
        id,
        (pedido) => _agendamentos.reagendar(pedido, dataHora),
      );

  Future<String?> cancelarAgendamento(String id) =>
      _alterarAgendamento(id, _agendamentos.cancelar);

  Future<String?> _alterarAgendamento(
    String id,
    Future<String?> Function(Solicitacao) acao,
  ) async {
    if (_gravando) return 'Aguarde o término da gravação do pedido.';
    final pedido = _pedidoVisivel(id);
    if (pedido == null) return 'Solicitação não encontrada.';
    _gravando = true;
    try {
      return await acao(pedido);
    } finally {
      _gravando = false;
    }
  }

  bool _anexosValidos(String cidadaoId, AnexosSolicitacao anexos) {
    final documentos = _documentos.documentosDoCidadao(cidadaoId);
    final rgValido =
        anexos.rgId == null ||
        documentos.any(
          (doc) => doc.id == anexos.rgId && doc.tipo == TipoDocumento.rg,
        );
    final documentoValido =
        anexos.documentoId == null ||
        documentos.any(
          (doc) => doc.id == anexos.documentoId && doc.tipo != TipoDocumento.rg,
        );
    return rgValido && documentoValido;
  }

  void listar() {
    emit(
      SolicitacaoCarregada(_solicitacoes.where(_visivelParaCidadao).toList()),
    );
  }

  void aplicarStatusRemotos(Map<String, String> status) {
    if (isClosed || _cidadaoId == null) return;
    var mudou = false;
    for (var indice = 0; indice < _solicitacoes.length; indice++) {
      final pedido = _solicitacoes[indice];
      final novoStatus = status[pedido.id];
      if (novoStatus == null || pedido.excluido) continue;
      _solicitacoes[indice] = pedido.copyWith(status: novoStatus);
      mudou = true;
    }
    if (mudou) listar();
  }

  Future<String?> cadastrar({
    required String tipoServico,
    AnexosSolicitacao anexos = Solicitacao.semAnexos,
  }) async {
    final cidadaoId = _cidadaoId;
    if (cidadaoId == null) {
      return 'Entre em uma conta para criar uma solicitação.';
    }
    if (!_anexosValidos(cidadaoId, anexos)) {
      return 'Selecione documentos do tipo correto na sua biblioteca.';
    }

    final agora = DateTime.now();
    return _gravar(
      Solicitacao(
        id: gerarIdLocal(),
        tipoServico: tipoServico,
        cidadaoId: cidadaoId,
        anexos: anexos,
        criadoEm: agora,
        atualizadoEm: agora,
      ),
    );
  }

  Future<String?> editar({
    required String id,
    required String tipoServico,
    AnexosSolicitacao? anexos,
  }) async {
    final pedido = _pedidoVisivel(id);
    if (pedido == null) return 'Solicitação não encontrada.';
    if (pedido.status != 'Rascunho') {
      return 'Somente rascunhos podem ser editados.';
    }
    if (tipoServico != pedido.tipoServico &&
        _agendamentos.doPedido(id)?.ativo == true) {
      return 'O tipo de um pedido agendado não pode ser alterado.';
    }
    if (anexos != null && !_anexosValidos(pedido.cidadaoId, anexos)) {
      return 'Selecione documentos do tipo correto na sua biblioteca.';
    }

    return _gravar(
      pedido.copyWith(
        tipoServico: tipoServico,
        anexos: anexos,
        atualizadoEm: _dataDaAlteracao(pedido),
        sincronizado: false,
      ),
    );
  }

  Future<String?> excluir(String id) async {
    final pedido = _pedidoVisivel(id);
    if (pedido == null) return 'Solicitação não encontrada.';
    if (pedido.status != 'Rascunho') {
      return 'Somente rascunhos podem ser excluídos.';
    }

    return _gravar(
      pedido.copyWith(
        excluido: true,
        atualizadoEm: _dataDaAlteracao(pedido),
        sincronizado: false,
      ),
    );
  }

  Future<String?> _gravar(Solicitacao pedido) async {
    if (_gravando) return 'Aguarde o término da gravação do pedido.';
    _gravando = true;
    try {
      await _repositorio.salvarPedido(pedido);
      if (isClosed) return null;
      if (pedido.excluido) _agendamentos.removerDoPedido(pedido.id);
      if (_cidadaoId == pedido.cidadaoId) {
        final index = _solicitacoes.indexWhere((item) => item.id == pedido.id);
        if (index == -1) {
          _solicitacoes.add(pedido);
        } else {
          _solicitacoes[index] = pedido.copyWith(
            status: _solicitacoes[index].status,
          );
        }
        listar();
      }
      return null;
    } on Exception {
      return 'Não foi possível gravar a solicitação.';
    } finally {
      _gravando = false;
    }
  }

  DateTime _dataDaAlteracao(Solicitacao pedido) {
    final agora = DateTime.now();
    return agora.isAfter(pedido.atualizadoEm)
        ? agora
        : pedido.atualizadoEm.add(const Duration(microseconds: 1));
  }
}
