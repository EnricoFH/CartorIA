import 'dart:io';

import 'package:cartoria/cubits/agendamento_cubit.dart';
import 'package:cartoria/cubits/documento_cubit.dart';
import 'package:cartoria/cubits/solicitacao_cubit.dart';
import 'package:cartoria/cubits/solicitacao_state.dart';
import 'package:cartoria/dados/banco_local.dart';
import 'package:cartoria/models/cidadao.dart';
import 'package:cartoria/models/documento.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  test('Migra pedidos, preserva anexos e grava a exclusão lógica', () async {
    final pasta = await Directory.systemTemp.createTemp('cartoria-pedidos-');
    final arquivo = File.fromUri(pasta.uri.resolve('cartoria.sqlite'));
    var banco = BancoLocal(NativeDatabase(arquivo));
    final agendamentos = AgendamentoCubit();
    var biblioteca = DocumentoCubit(repositorio: banco);
    var cubit = SolicitacaoCubit(biblioteca, agendamentos, banco);
    addTearDown(() async {
      await cubit.close();
      await biblioteca.close();
      await agendamentos.close();
      await banco.close();
      await pasta.delete(recursive: true);
    });

    Future<void> reabrir() async {
      await cubit.close();
      await biblioteca.close();
      await banco.close();
      banco = BancoLocal(NativeDatabase(arquivo));
      biblioteca = DocumentoCubit(repositorio: banco);
      cubit = SolicitacaoCubit(biblioteca, agendamentos, banco);
    }

    for (final id in ['1', '2']) {
      expect(
        await banco.cadastrar((
          cidadao: Cidadao(
            id: id,
            nome: 'Cidadão de teste',
            cpf: id.padLeft(11, '0'),
            telefone: '00000000000',
            email: 'teste$id@exemplo.com',
          ),
          sal: '',
          hash: '',
        )),
        isNull,
      );
    }
    final rg = Documento(
      id: 'rg',
      cidadaoId: '1',
      tipo: TipoDocumento.rg,
      nome: 'rg.png',
      arquivo: XFile('rg.png'),
    );
    final contrato = Documento(
      id: 'contrato',
      cidadaoId: '1',
      tipo: TipoDocumento.contrato,
      nome: 'contrato.png',
      arquivo: XFile('contrato.png'),
    );
    await banco.salvarDocumento(rg);
    await banco.salvarDocumento(contrato);
    await banco.customStatement('DROP TABLE pedidos');
    await banco.customStatement('DROP TABLE agendamentos');
    await banco.customStatement('DROP TABLE configuracoes_sync');
    await banco.customStatement('PRAGMA user_version = 2');
    await reabrir();

    await biblioteca.carregar('1');
    await cubit.selecionarCidadao('1');
    expect(biblioteca.state.map((doc) => doc.id), ['rg', 'contrato']);
    expect(
      await cubit.cadastrar(
        tipoServico: 'Procuração',
        anexos: (rgId: rg.id, documentoId: contrato.id),
      ),
      isNull,
    );
    final original = (cubit.state as SolicitacaoCarregada).solicitacoes.single;
    await expectLater(banco.excluirDocumento(rg), throwsException);
    await expectLater(banco.excluir('1'), throwsException);
    await cubit.selecionarCidadao('2');
    expect((cubit.state as SolicitacaoCarregada).solicitacoes, isEmpty);

    await reabrir();
    await biblioteca.carregar('1');
    await cubit.selecionarCidadao('1');
    final restaurado =
        (cubit.state as SolicitacaoCarregada).solicitacoes.single;
    expect(restaurado.id, original.id);
    expect(restaurado.anexos, original.anexos);
    expect(restaurado.criadoEm, original.criadoEm);
    expect(
      await cubit.editar(
        id: original.id,
        tipoServico: 'Certidão de nascimento',
        anexos: (rgId: rg.id, documentoId: null),
      ),
      isNull,
    );

    await reabrir();
    await biblioteca.carregar('1');
    await cubit.selecionarCidadao('1');
    final editado = (cubit.state as SolicitacaoCarregada).solicitacoes.single;
    expect(editado.tipoServico, 'Certidão de nascimento');
    expect(editado.anexos, (rgId: 'rg', documentoId: null));
    expect(await cubit.excluir(original.id), isNull);
    await reabrir();
    await cubit.selecionarCidadao('1');
    expect((cubit.state as SolicitacaoCarregada).solicitacoes, isEmpty);
    final excluido = (await banco.listarPedidosDoCidadao('1')).single;
    expect(excluido.id, original.id);
    expect(excluido.excluido, isTrue);
    expect(excluido.sincronizado, isFalse);
    await banco.excluirDocumento(rg);
  });
}
