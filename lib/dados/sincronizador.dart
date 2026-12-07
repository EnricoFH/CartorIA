import 'dart:async';
import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:http/http.dart' as http;

import 'base_sincronizacao.dart';

class Sincronizador {
  Sincronizador(
    this._base,
    this._endpoint,
    this._lerArquivo, {
    http.Client? cliente,
  }) : _cliente = cliente ?? http.Client();

  final BaseSincronizacao _base;
  final Uri _endpoint;
  final Future<List<int>> Function(String caminho) _lerArquivo;
  final http.Client _cliente;
  Timer? _timer;
  Future<bool>? _emCurso;
  void Function(Map<String, String>)? _aoReceberStatus;

  void iniciar(void Function(Map<String, String>) aoReceberStatus) {
    _aoReceberStatus = aoReceberStatus;
    _timer ??= Timer.periodic(
      const Duration(seconds: 10),
      (_) => unawaited(sincronizar()),
    );
    unawaited(sincronizar());
  }

  Future<bool> sincronizar() {
    return _emCurso ??= _sincronizar().whenComplete(() => _emCurso = null);
  }

  Future<bool> _sincronizar() async {
    try {
      final credencial = await _base.credencialDaInstalacao();
      final headers = {
        'Authorization': 'Bearer $credencial',
        'Content-Type': 'application/json',
      };
      final lote = await _base.prepararLote();
      final digest = await Sha256().hash(
        utf8.encode(
          jsonEncode([_endpoint.toString(), lote.dados, lote.arquivos]),
        ),
      );
      final versao = base64UrlEncode(digest.bytes);
      final ultimaVersao = await _base.ultimaVersaoSincronizada();
      final limite = const Duration(seconds: 8);
      String? versaoEnviada;
      http.Response? resposta;
      if (ultimaVersao == versao) {
        resposta = await _cliente
            .get(_endpoint, headers: headers)
            .timeout(limite);
      }
      if (resposta == null || resposta.statusCode == 404) {
        final imagens = <String, String>{};
        for (final arquivo in lote.arquivos.entries) {
          imagens[arquivo.key] = base64Encode(await _lerArquivo(arquivo.value));
        }
        final revisao = await _base.reservarRevisao();
        resposta = await _cliente
            .put(
              _endpoint,
              headers: headers,
              body: jsonEncode({
                ...lote.dados,
                'imagens': imagens,
                'revisao': revisao,
              }),
            )
            .timeout(limite);
        versaoEnviada = versao;
      }
      if (resposta.statusCode != 200) return false;

      final corpo = jsonDecode(resposta.body);
      if (corpo is! Map<String, dynamic> ||
          corpo['status'] is! Map<String, dynamic>) {
        return false;
      }
      final status = corpo['status'] as Map<String, dynamic>;
      final alterados = await _base.confirmarSincronizacao(
        versao: versaoEnviada,
        versoesPedidos: lote.versoesPedidos,
        statusRemotos: {
          for (final entrada in status.entries)
            if (entrada.value is String) entrada.key: entrada.value as String,
        },
      );
      if (alterados.isNotEmpty) _aoReceberStatus?.call(alterados);
      return true;
    } on Exception {
      return false;
    }
  }

  Future<void> close() async {
    _timer?.cancel();
    _aoReceberStatus = null;
    _cliente.close();
    await _emCurso;
  }
}
