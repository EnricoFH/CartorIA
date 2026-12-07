import 'dart:io';

import 'package:cartoria/cubits/documento_cubit.dart';
import 'package:cartoria/dados/banco_local.dart';
import 'package:cartoria/models/cidadao.dart';
import 'package:cartoria/models/documento.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  test('Migra o banco e mantém a biblioteca separada por conta', () async {
    final pasta = await Directory.systemTemp.createTemp('cartoria-documentos-');
    final arquivo = File.fromUri(pasta.uri.resolve('cartoria.sqlite'));
    var banco = BancoLocal(NativeDatabase(arquivo));
    DocumentoCubit? documentos;
    addTearDown(() async {
      await documentos?.close();
      await banco.close();
      await pasta.delete(recursive: true);
    });

    for (final numero in ['1', '2']) {
      expect(
        await banco.cadastrar((
          cidadao: Cidadao(
            id: numero,
            nome: 'Cidadão de teste $numero',
            cpf: numero.padLeft(11, '0'),
            telefone: '00000000000',
            email: 'teste$numero@exemplo.com',
          ),
          sal: '',
          hash: '',
        )),
        isNull,
      );
    }

    // Reproduz o esquema anterior, que tinha apenas a tabela de contas.
    await banco.customStatement('DROP TABLE documentos');
    await banco.customStatement('DROP TABLE pedidos');
    await banco.customStatement('DROP TABLE agendamentos');
    await banco.customStatement('DROP TABLE configuracoes_sync');
    await banco.customStatement('PRAGMA user_version = 1');
    await banco.close();
    banco = BancoLocal(NativeDatabase(arquivo));
    expect((await banco.buscarPorEmail('teste1@exemplo.com'))?.cidadao.id, '1');

    Future<XFile> criarImagem(String nome, int byte) async {
      final fonte = File.fromUri(pasta.uri.resolve(nome));
      await fonte.writeAsBytes([byte]);
      return XFile(fonte.path);
    }

    final imagens = [
      await criarImagem('rg.png', 1),
      await criarImagem('contrato.png', 2),
      await criarImagem('rg-atualizado.png', 3),
    ];

    DocumentoCubit abrirBiblioteca() {
      return DocumentoCubit(
        repositorio: banco,
        selecionarImagem: (_) async => imagens.removeAt(0),
        guardarImagem: (imagem) async {
          final pastaAnexo = await pasta.createTemp('anexo_');
          final copia = File.fromUri(pastaAnexo.uri.resolve('imagem'));
          await imagem.saveTo(copia.path);
          return XFile(copia.path, name: imagem.name);
        },
        removerImagem: (copia) => File(copia.path).delete(),
      );
    }

    Future<DocumentoCubit> reabrirBanco() async {
      await documentos?.close();
      await banco.close();
      banco = BancoLocal(NativeDatabase(arquivo));
      final biblioteca = abrirBiblioteca();
      documentos = biblioteca;
      return biblioteca;
    }

    var biblioteca = abrirBiblioteca();
    documentos = biblioteca;
    await biblioteca.carregar('1');
    await biblioteca.cadastrarFoto(
      cidadaoId: '1',
      tipo: TipoDocumento.rg,
      origem: ImageSource.camera,
    );
    final original = biblioteca.state.single;
    await biblioteca.carregar('2');
    expect(biblioteca.state, isEmpty);
    await biblioteca.cadastrarFoto(
      cidadaoId: '2',
      tipo: TipoDocumento.contrato,
      origem: ImageSource.gallery,
    );

    biblioteca = await reabrirBanco();
    await biblioteca.carregar('1');
    final restaurado = biblioteca.state.single;
    expect(restaurado.id, original.id);
    expect(restaurado.tipo, TipoDocumento.rg);
    expect(restaurado.nome, 'rg.png');
    expect(restaurado.arquivo.path, original.arquivo.path);
    expect(await restaurado.arquivo.readAsBytes(), [1]);
    await biblioteca.substituirFoto(restaurado, ImageSource.camera);
    expect(await File(original.arquivo.path).exists(), isFalse);

    biblioteca = await reabrirBanco();
    await biblioteca.carregar('1');
    final atualizado = biblioteca.state.single;
    expect(atualizado.id, original.id);
    expect(atualizado.nome, 'rg-atualizado.png');
    expect(await atualizado.arquivo.readAsBytes(), [3]);
    expect(await biblioteca.excluir(atualizado, emUso: false), isTrue);
    expect(await File(atualizado.arquivo.path).exists(), isFalse);

    biblioteca = await reabrirBanco();
    await biblioteca.carregar('1');
    expect(biblioteca.state, isEmpty);
    await biblioteca.carregar('2');
    final contrato = biblioteca.state.single;
    expect(contrato.nome, 'contrato.png');
    expect(await contrato.arquivo.readAsBytes(), [2]);
    await banco.excluir('2');
    expect(await banco.listarDoCidadao('2'), isEmpty);
    await biblioteca.excluirDaConta('2');
    expect(await File(contrato.arquivo.path).exists(), isFalse);
  });
}
