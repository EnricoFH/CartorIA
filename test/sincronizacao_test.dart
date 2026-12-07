import 'dart:convert';
import 'dart:io';

import 'package:cartoria/dados/banco_local.dart';
import 'package:cartoria/dados/sincronizador.dart';
import 'package:cartoria/models/agendamento.dart';
import 'package:cartoria/models/documento.dart';
import 'package:cartoria/models/solicitacao.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  final urlReal = Platform.environment['CARTORIA_TESTE_URL'];
  test(
    'Cliente Flutter reconecta à API real e aplica status do PostgreSQL',
    () async {
      final banco = BancoLocal(NativeDatabase.memory());
      final rede = http.Client();
      var offline = true;
      final cliente = MockClient((requisicao) async {
        if (offline) throw const SocketException('sem conexão');
        final copia = http.Request(requisicao.method, requisicao.url)
          ..headers.addAll(requisicao.headers)
          ..bodyBytes = requisicao.bodyBytes;
        final resposta = await rede.send(copia);
        return http.Response.fromStream(resposta);
      });
      final endpoint = Uri.parse('$urlReal/sync');
      final sync = Sincronizador(
        banco,
        endpoint,
        (_) async => [],
        cliente: cliente,
      );
      addTearDown(() async {
        await sync.close();
        rede.close();
        await banco.close();
      });
      final agora = DateTime.now();
      final id = 'pedido-teste-${agora.microsecondsSinceEpoch}';
      await banco.salvarPedido(
        Solicitacao(
          id: id,
          cidadaoId: 'admin',
          tipoServico: 'Procuração',
          criadoEm: agora,
          atualizadoEm: agora,
        ),
      );
      expect(await sync.sincronizar(), isFalse);
      expect(
        (await banco.listarPedidosDoCidadao('admin')).single.sincronizado,
        isFalse,
      );
      offline = false;
      expect(await sync.sincronizar(), isTrue);
      expect(
        (await banco.listarPedidosDoCidadao('admin')).single.sincronizado,
        isTrue,
      );
      final alteracao = await rede.patch(
        Uri.parse('$urlReal/pedidos/$id/status'),
        headers: {
          'Authorization':
              'Bearer ${Platform.environment['CARTORIA_ADMIN_TOKEN']}',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'status': 'Aprovado'}),
      );
      expect(alteracao.statusCode, 200);
      expect(await sync.sincronizar(), isTrue);
      expect(
        (await banco.listarPedidosDoCidadao('admin')).single.status,
        'Aprovado',
      );
    },
    skip: urlReal == null,
  );

  test(
    'Retém pendências offline, envia ao reconectar e recebe status',
    () async {
      final banco = BancoLocal(NativeDatabase.memory());
      var online = false;
      var envios = 0;
      var servidor = <String, String>{};
      final cliente = MockClient((requisicao) async {
        if (!online) throw const SocketException('sem conexão');
        expect(
          requisicao.headers['authorization'],
          matches(r'^Bearer [\w-]{44}$'),
        );
        if (requisicao.method == 'PUT') {
          envios++;
          final lote = jsonDecode(requisicao.body) as Map<String, dynamic>;
          expect(
            lote.keys,
            containsAll([
              'cidadaos',
              'documentos',
              'pedidos',
              'agendamentos',
              'imagens',
            ]),
          );
          expect(lote['imagens'], {'rg': 'AQI='});
          expect(lote['pedidos'].single['rgId'], 'rg');
          expect(lote['agendamentos'].single['solicitacaoId'], 'pedido');
          expect(lote['documentos'].single.containsKey('caminho'), isFalse);
        } else {
          expect(requisicao.method, 'GET');
        }
        return http.Response(jsonEncode({'status': servidor}), 200);
      });
      final sync = Sincronizador(
        banco,
        Uri.parse('http://localhost/sync'),
        (_) async => [1, 2],
        cliente: cliente,
      );
      addTearDown(() async {
        await sync.close();
        await banco.close();
      });
      final agora = DateTime.now();
      await banco.salvarDocumento(
        Documento(
          id: 'rg',
          cidadaoId: 'admin',
          tipo: TipoDocumento.rg,
          nome: 'rg.png',
          arquivo: XFile('privado/rg.png'),
        ),
      );
      final pedido = Solicitacao(
        id: 'pedido',
        cidadaoId: 'admin',
        tipoServico: Solicitacao.reconhecimentoDeFirma,
        anexos: (rgId: 'rg', documentoId: null),
        criadoEm: agora,
        atualizadoEm: agora,
      );
      await banco.salvarPedido(pedido);
      await banco.salvarAgendamento(
        pedido,
        Agendamento(
          id: 'agenda',
          solicitacaoId: pedido.id,
          dataHora: agora.add(const Duration(days: 1)),
        ),
      );
      expect(await sync.sincronizar(), isFalse);
      expect(
        (await banco.listarPedidosDoCidadao('admin')).single.sincronizado,
        isFalse,
      );
      expect(await banco.ultimaVersaoSincronizada(), isNull);

      online = true;
      expect(await sync.sincronizar(), isTrue);
      expect(envios, 1);
      expect(
        (await banco.listarPedidosDoCidadao('admin')).single.sincronizado,
        isTrue,
      );
      servidor = {'pedido': 'Em análise'};
      expect(await sync.sincronizar(), isTrue);
      expect(envios, 1);
      expect(
        (await banco.listarPedidosDoCidadao('admin')).single.status,
        'Em análise',
      );
    },
  );
}
