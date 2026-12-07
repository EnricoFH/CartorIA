import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/foundation.dart';

typedef DadosDerivacao = ({String senha, String sal});

class SenhaLocal {
  const SenhaLocal({this.derivar = _derivarEmIsolado});

  final Future<List<int>> Function(DadosDerivacao) derivar;

  Future<({String sal, String hash})> gerar(String senha) async {
    final aleatorio = Random.secure();
    final sal = base64Encode(List.generate(16, (_) => aleatorio.nextInt(256)));
    final hash = await derivar((senha: senha, sal: sal));
    return (sal: sal, hash: base64Encode(hash));
  }

  Future<bool> conferir(String senha, String sal, String hash) async {
    final informado = await derivar((senha: senha, sal: sal));
    final armazenado = base64Decode(hash);
    if (informado.length != armazenado.length) return false;

    var diferenca = 0;
    for (var i = 0; i < armazenado.length; i++) {
      diferenca |= armazenado[i] ^ informado[i];
    }
    return diferenca == 0;
  }

  static Future<List<int>> _derivarEmIsolado(DadosDerivacao entrada) {
    return compute(_pbkdf2, entrada);
  }

  static Future<List<int>> _pbkdf2(DadosDerivacao entrada) async {
    final algoritmo = Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: 600000,
      bits: 256,
    );
    final chave = await algoritmo.deriveKey(
      secretKey: SecretKey(utf8.encode(entrada.senha)),
      nonce: base64Decode(entrada.sal),
    );
    return chave.extractBytes();
  }
}
