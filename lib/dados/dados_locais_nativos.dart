import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import 'banco_local.dart';
import 'dados_locais.dart';
import 'sincronizador.dart';

DadosLocais criarDadosLocais() {
  final banco = BancoLocal(
    LazyDatabase(() async {
      final diretorio = await getApplicationSupportDirectory();
      await diretorio.create(recursive: true);
      final arquivo = File.fromUri(diretorio.uri.resolve('cartoria.sqlite'));
      return NativeDatabase.createInBackground(arquivo);
    }),
  );
  const url = String.fromEnvironment('CARTORIA_API_URL');
  final base = Uri.tryParse(url);
  final endpoint =
      base != null &&
          base.hasAuthority &&
          (base.scheme == 'https' ||
              (kDebugMode &&
                  base.scheme == 'http' &&
                  {'10.0.2.2', '127.0.0.1', 'localhost'}.contains(base.host)))
      ? base.replace(path: '${base.path.replaceFirst(RegExp(r'/$'), '')}/sync')
      : null;
  return DadosLocais(
    contas: banco,
    documentos: banco,
    solicitacoes: banco,
    agendamentos: banco,
    sincronizador: endpoint == null
        ? null
        : Sincronizador(
            banco,
            endpoint,
            (caminho) => File(caminho).readAsBytes(),
          ),
  );
}
