import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../dados/id_local.dart';
import '../dados/repositorio_documentos.dart';
import '../models/documento.dart';

class DocumentoCubit extends Cubit<List<Documento>> {
  DocumentoCubit({
    RepositorioDocumentos? repositorio,
    Future<XFile?> Function(ImageSource)? selecionarImagem,
    Future<XFile> Function(XFile)? guardarImagem,
    Future<void> Function(XFile)? removerImagem,
  }) : _repositorio = repositorio ?? RepositorioDocumentosEmMemoria(),
       _selecionarImagem = selecionarImagem ?? _abrirSeletor,
       _guardarImagem = guardarImagem ?? _copiarParaAplicativo,
       _removerImagem = removerImagem ?? _apagarCopia,
       super(const []);

  final RepositorioDocumentos _repositorio;
  final Future<XFile?> Function(ImageSource) _selecionarImagem;
  final Future<XFile> Function(XFile) _guardarImagem;
  final Future<void> Function(XFile) _removerImagem;
  final Set<String> _emAlteracao = {};
  Future<void> _pendencias = Future.value();
  String? _cidadaoId;

  Future<T> _emOrdem<T>(Future<T> Function() operacao) {
    final resultado = _pendencias.then((_) => operacao());
    _pendencias = resultado.then<void>((_) {}, onError: (Object _) {});
    return resultado;
  }

  bool _sessaoAtiva(String cidadaoId) => !isClosed && _cidadaoId == cidadaoId;

  Future<void> carregar(String cidadaoId) {
    _cidadaoId = cidadaoId;
    emit(const []);
    return _emOrdem(() async {
      if (!_sessaoAtiva(cidadaoId)) return;
      final documentos = await _repositorio.listarDoCidadao(cidadaoId);
      if (_sessaoAtiva(cidadaoId)) emit(List.unmodifiable(documentos));
    });
  }

  void limparSessao() {
    _cidadaoId = null;
    emit(const []);
  }

  Future<void> aguardarAlteracoes() => _pendencias;

  Iterable<Documento> documentosDoCidadao(String cidadaoId) {
    return state.where((documento) => documento.cidadaoId == cidadaoId);
  }

  Future<Documento?> cadastrarFoto({
    required String cidadaoId,
    required TipoDocumento tipo,
    required ImageSource origem,
  }) async {
    if (!_sessaoAtiva(cidadaoId)) return null;
    final imagem = await _selecionarImagem(origem);
    if (imagem == null || !_sessaoAtiva(cidadaoId)) return null;

    return _emOrdem(() async {
      if (!_sessaoAtiva(cidadaoId)) return null;
      final documento = Documento(
        id: gerarIdLocal(),
        cidadaoId: cidadaoId,
        tipo: tipo,
        nome: imagem.name,
        arquivo: await _guardarImagem(imagem),
      );
      await _salvarNovaCopia(documento);
      if (_sessaoAtiva(cidadaoId)) {
        emit(List.unmodifiable([...state, documento]));
        return documento;
      }
      return null;
    });
  }

  Future<void> substituirFoto(Documento documento, ImageSource origem) async {
    if (!state.contains(documento) || !_emAlteracao.add(documento.id)) return;

    try {
      final imagem = await _selecionarImagem(origem);
      final cidadaoId = documento.cidadaoId;
      if (imagem == null || !_sessaoAtiva(cidadaoId)) return;

      await _emOrdem(() async {
        if (!_sessaoAtiva(cidadaoId)) return;
        final atualizado = Documento(
          id: documento.id,
          cidadaoId: cidadaoId,
          tipo: documento.tipo,
          nome: imagem.name,
          arquivo: await _guardarImagem(imagem),
        );
        await _salvarNovaCopia(atualizado);
        if (_sessaoAtiva(cidadaoId)) {
          emit(
            List.unmodifiable([
              for (final atual in state)
                atual.id == atualizado.id ? atualizado : atual,
            ]),
          );
        }
        await _apagarSemAfetarCatalogo(documento.arquivo);
      });
    } finally {
      _emAlteracao.remove(documento.id);
    }
  }

  Future<void> _salvarNovaCopia(Documento documento) async {
    try {
      await _repositorio.salvarDocumento(documento);
    } on Exception {
      await _apagarSemAfetarCatalogo(documento.arquivo);
      rethrow;
    }
  }

  Future<void> _apagarSemAfetarCatalogo(XFile arquivo) async {
    try {
      await _removerImagem(arquivo);
    } on Exception {
      // Uma falha de limpeza não altera a cópia já registrada no catálogo.
    }
  }

  Future<bool> excluir(Documento documento, {required bool emUso}) async {
    if (emUso ||
        !state.contains(documento) ||
        !_emAlteracao.add(documento.id)) {
      return false;
    }

    final posicao = state.indexOf(documento);
    var registroRemovido = false;
    // Retira da seleção de anexos enquanto a cópia local é removida.
    emit(List.unmodifiable(state.where((atual) => atual.id != documento.id)));
    try {
      await _emOrdem(() async {
        await _repositorio.excluirDocumento(documento);
        registroRemovido = true;
        try {
          await _removerImagem(documento.arquivo);
        } on Exception {
          await _repositorio.salvarDocumento(documento);
          registroRemovido = false;
          rethrow;
        }
      });
      return true;
    } on Exception {
      if (!registroRemovido && _sessaoAtiva(documento.cidadaoId)) {
        final catalogo = [...state];
        final indice = posicao < catalogo.length ? posicao : catalogo.length;
        catalogo.insert(indice, documento);
        emit(List.unmodifiable(catalogo));
      }
      rethrow;
    } finally {
      _emAlteracao.remove(documento.id);
    }
  }

  Future<void> excluirDaConta(String cidadaoId) {
    final copias = documentosDoCidadao(cidadaoId).toList();
    limparSessao();
    return _emOrdem(() async {
      try {
        await _repositorio.excluirDocumentosDoCidadao(cidadaoId);
      } finally {
        for (final documento in copias) {
          await _apagarSemAfetarCatalogo(documento.arquivo);
        }
      }
    });
  }

  @override
  Future<void> close() {
    _cidadaoId = null;
    return super.close();
  }

  static Future<XFile?> _abrirSeletor(ImageSource origem) {
    return ImagePicker().pickImage(source: origem, requestFullMetadata: false);
  }

  static Future<XFile> _copiarParaAplicativo(XFile imagem) async {
    if (kIsWeb) return imagem;

    final diretorio = await getApplicationSupportDirectory();
    final pastaAnexo = await diretorio.createTemp('anexo_');
    final caminho = pastaAnexo.uri.resolve('imagem').toFilePath();
    try {
      await imagem.saveTo(caminho);
    } on Exception {
      await pastaAnexo.delete(recursive: true);
      rethrow;
    }
    return XFile(caminho, name: imagem.name, mimeType: imagem.mimeType);
  }

  static Future<void> _apagarCopia(XFile arquivo) async {
    if (kIsWeb) return;

    final copia = File(arquivo.path).absolute;
    final pasta = copia.parent;
    final suporte = await getApplicationSupportDirectory();
    if (pasta.parent.uri != suporte.absolute.uri ||
        !pasta.uri.pathSegments
            .where((parte) => parte.isNotEmpty)
            .last
            .startsWith('anexo_') ||
        copia.uri.pathSegments.last != 'imagem') {
      throw FileSystemException('O arquivo não pertence à biblioteca do app.');
    }
    if (await copia.exists()) await copia.delete();
    try {
      await pasta.delete();
    } on FileSystemException {
      // A falha ao remover a pasta vazia não invalida a remoção da foto.
    }
  }
}
