import 'dart:convert';
import 'dart:math';

String gerarIdLocal() {
  final aleatorio = Random.secure();
  return base64UrlEncode(List.generate(16, (_) => aleatorio.nextInt(256)));
}
