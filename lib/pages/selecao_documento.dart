import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/documento.dart';

bool get cameraDisponivel =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);

Future<TipoDocumento?> escolherTipoDocumento(
  BuildContext context, {
  bool incluirRg = true,
}) {
  return showDialog<TipoDocumento>(
    context: context,
    builder: (dialogContext) => SimpleDialog(
      title: const Text('Tipo de documento'),
      children: [
        for (final tipo in TipoDocumento.values)
          if (incluirRg || tipo != TipoDocumento.rg)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(dialogContext, tipo),
              child: Text(tipo.rotulo),
            ),
      ],
    ),
  );
}

Future<ImageSource?> escolherOrigemDaFoto(BuildContext context) {
  if (!cameraDisponivel) return Future.value(ImageSource.gallery);
  return showDialog<ImageSource>(
    context: context,
    builder: (dialogContext) => SimpleDialog(
      title: const Text('Origem da foto'),
      children: [
        SimpleDialogOption(
          onPressed: () => Navigator.pop(dialogContext, ImageSource.camera),
          child: const Text('Câmera'),
        ),
        SimpleDialogOption(
          onPressed: () => Navigator.pop(dialogContext, ImageSource.gallery),
          child: const Text('Galeria'),
        ),
      ],
    ),
  );
}
