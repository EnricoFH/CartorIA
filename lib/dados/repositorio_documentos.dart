import '../models/documento.dart';

abstract interface class RepositorioDocumentos {
  Future<List<Documento>> listarDoCidadao(String cidadaoId);
  Future<void> salvarDocumento(Documento documento);
  Future<void> excluirDocumento(Documento documento);
  Future<void> excluirDocumentosDoCidadao(String cidadaoId);
}

class RepositorioDocumentosEmMemoria implements RepositorioDocumentos {
  final _documentos = <String, Documento>{};

  @override
  Future<List<Documento>> listarDoCidadao(String cidadaoId) async {
    return _documentos.values
        .where((documento) => documento.cidadaoId == cidadaoId)
        .toList();
  }

  @override
  Future<void> salvarDocumento(Documento documento) async {
    _documentos[documento.id] = documento;
  }

  @override
  Future<void> excluirDocumento(Documento documento) async {
    _documentos.remove(documento.id);
  }

  @override
  Future<void> excluirDocumentosDoCidadao(String cidadaoId) async {
    _documentos.removeWhere((_, documento) => documento.cidadaoId == cidadaoId);
  }
}
