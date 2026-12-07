import 'dart:convert';
import 'dart:io';

import 'package:cartoria/cubits/cidadao_cubit.dart';
import 'package:cartoria/dados/banco_local.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Mantém a conta e o ID ao fechar e reabrir o SQLite', () async {
    final pasta = await Directory.systemTemp.createTemp('cartoria-teste-');
    final arquivo = File.fromUri(pasta.uri.resolve('cartoria.sqlite'));
    BancoLocal banco = BancoLocal(NativeDatabase(arquivo));
    var cidadaos = CidadaoCubit(banco);
    addTearDown(() async {
      if (!cidadaos.isClosed) await cidadaos.close();
      await banco.close();
      await pasta.delete(recursive: true);
    });

    const email = 'cidadao@exemplo.com';
    const senha = 'senha-de-teste';
    expect(
      await cidadaos.cadastrar(
        nome: 'Cidadão de teste',
        cpf: '00000000000',
        telefone: '00000000000',
        email: email,
        senha: senha,
      ),
      isNull,
    );
    final registro = (await banco.buscarPorEmail(email))!;
    final id = registro.cidadao.id;
    expect(registro.hash, isNot(senha));
    expect(base64Decode(registro.hash), hasLength(32));
    expect(base64Decode(registro.sal), hasLength(16));
    await cidadaos.close();
    await banco.close();
    expect(await arquivo.exists(), isTrue);

    banco = BancoLocal(NativeDatabase(arquivo));
    cidadaos = CidadaoCubit(banco);
    expect(await cidadaos.entrar(email, 'senha-incorreta'), isNull);
    final conta = await cidadaos.entrar(email.toUpperCase(), senha);
    expect(conta?.id, id);
    expect(conta?.nome, 'Cidadão de teste');
    expect(conta?.cpf, '00000000000');
    expect(conta?.telefone, '00000000000');

    const novoEmail = 'novo@exemplo.com';
    expect(
      await cidadaos.editarPerfil(
        nome: 'Perfil atualizado',
        telefone: '00000000001',
        email: novoEmail,
      ),
      isNull,
    );
    await cidadaos.close();
    await banco.close();

    banco = BancoLocal(NativeDatabase(arquivo));
    cidadaos = CidadaoCubit(banco);
    expect(await cidadaos.entrar(email, senha), isNull);
    final atualizado = await cidadaos.entrar(novoEmail, senha);
    expect(atualizado?.id, id);
    expect(atualizado?.nome, 'Perfil atualizado');
    expect(atualizado?.telefone, '00000000001');
    expect(await cidadaos.excluirPerfil(temSolicitacoesAtivas: false), isNull);
    await cidadaos.close();
    await banco.close();

    banco = BancoLocal(NativeDatabase(arquivo));
    cidadaos = CidadaoCubit(banco);
    expect(await cidadaos.entrar(novoEmail, senha), isNull);
  });
}
