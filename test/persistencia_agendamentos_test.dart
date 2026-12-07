import 'dart:io';

import 'package:cartoria/cubits/agendamento_cubit.dart';
import 'package:cartoria/dados/banco_local.dart';
import 'package:cartoria/models/agendamento.dart';
import 'package:cartoria/models/solicitacao.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Mantém data, reagendamento e cancelamento ao reabrir', () async {
    final pasta = await Directory.systemTemp.createTemp('cartoria-agenda-');
    final arquivo = File.fromUri(pasta.uri.resolve('cartoria.sqlite'));
    var banco = BancoLocal(NativeDatabase(arquivo));
    var agenda = AgendamentoCubit(banco);
    addTearDown(() async {
      await agenda.close();
      await banco.close();
      await pasta.delete(recursive: true);
    });
    Future<void> reabrir() async {
      await agenda.close();
      await banco.close();
      banco = BancoLocal(NativeDatabase(arquivo));
      agenda = AgendamentoCubit(banco);
    }

    final agora = DateTime.now();
    final pedido = Solicitacao(
      id: 'pedido',
      cidadaoId: 'admin',
      tipoServico: Solicitacao.reconhecimentoDeFirma,
      criadoEm: agora,
      atualizadoEm: agora,
    );
    await banco.salvarPedido(pedido);
    await banco.customStatement('DROP TABLE agendamentos');
    await banco.customStatement('DROP TABLE configuracoes_sync');
    await banco.customStatement('PRAGMA user_version = 3');
    await reabrir();
    final data = agora.add(const Duration(days: 1));
    expect(await agenda.agendar(pedido, data), isNull);
    final id = agenda.doPedido(pedido.id)!.id;

    await reabrir();
    await agenda.carregar({pedido.id});
    expect(agenda.doPedido(pedido.id)?.dataHora, data);
    final novaData = data.add(const Duration(hours: 2));
    expect(await agenda.reagendar(pedido, novaData), isNull);

    await reabrir();
    await agenda.carregar({pedido.id});
    expect(agenda.doPedido(pedido.id)?.id, id);
    expect(agenda.doPedido(pedido.id)?.dataHora, novaData);
    expect(await agenda.cancelar(pedido), isNull);

    await reabrir();
    await agenda.carregar({pedido.id});
    expect(agenda.doPedido(pedido.id)?.status, Agendamento.cancelado);
    await agenda.carregar({});
    expect(agenda.state, isEmpty);
  });
}
