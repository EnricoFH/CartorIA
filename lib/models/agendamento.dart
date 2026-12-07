class Agendamento {
  static const pendente = 'Pendente de confirmação';
  static const cancelado = 'Cancelado';

  final String id;
  final String solicitacaoId;
  final DateTime dataHora;
  final String status;

  const Agendamento({
    required this.id,
    required this.solicitacaoId,
    required this.dataHora,
    this.status = pendente,
  });

  bool get ativo => status != cancelado;

  Agendamento copyWith({DateTime? dataHora, String? status}) {
    return Agendamento(
      id: id,
      solicitacaoId: solicitacaoId,
      dataHora: dataHora ?? this.dataHora,
      status: status ?? this.status,
    );
  }
}
