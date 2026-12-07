typedef AnexosSolicitacao = ({String? rgId, String? documentoId});

class Solicitacao {
  static const AnexosSolicitacao semAnexos = (rgId: null, documentoId: null);
  static const reconhecimentoDeFirma = 'Reconhecimento de firma';

  final String id;
  final String tipoServico;
  final String status;
  final String cidadaoId;
  final String? envolvidoId;
  final AnexosSolicitacao anexos;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  final bool excluido;
  final bool sincronizado;

  bool get permiteAgendar =>
      !excluido && status == 'Rascunho' && tipoServico == reconhecimentoDeFirma;

  const Solicitacao({
    required this.id,
    required this.tipoServico,
    required this.cidadaoId,
    required this.criadoEm,
    required this.atualizadoEm,
    this.envolvidoId,
    this.anexos = semAnexos,
    this.status = 'Rascunho',
    this.excluido = false,
    this.sincronizado = false,
  });

  Solicitacao copyWith({
    String? tipoServico,
    String? status,
    AnexosSolicitacao? anexos,
    DateTime? atualizadoEm,
    bool? excluido,
    bool? sincronizado,
  }) {
    return Solicitacao(
      id: id,
      tipoServico: tipoServico ?? this.tipoServico,
      status: status ?? this.status,
      cidadaoId: cidadaoId,
      envolvidoId: envolvidoId,
      anexos: anexos ?? this.anexos,
      criadoEm: criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluido: excluido ?? this.excluido,
      sincronizado: sincronizado ?? this.sincronizado,
    );
  }
}
