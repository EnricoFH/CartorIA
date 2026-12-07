import 'package:image_picker/image_picker.dart';

enum TipoDocumento {
  rg('RG'),
  carteiraMotorista('Carteira de motorista'),
  certidaoNascimento('Certidão de nascimento'),
  certidaoCasamento('Certidão de casamento'),
  certidaoObito('Certidão de óbito'),
  boletimOcorrencia('Boletim de ocorrência'),
  contrato('Contrato');

  const TipoDocumento(this.rotulo);

  final String rotulo;
}

class Documento {
  final String id;
  final String cidadaoId;
  final TipoDocumento tipo;
  final String nome;
  final XFile arquivo;

  const Documento({
    required this.id,
    required this.cidadaoId,
    required this.tipo,
    required this.nome,
    required this.arquivo,
  });
}
