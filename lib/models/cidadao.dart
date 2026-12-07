class Cidadao {
  static const idDemonstracao = 'admin';

  final String id;
  final String nome;
  final String cpf;
  final String telefone;
  final String email;
  final String perfil;

  const Cidadao({
    required this.id,
    required this.nome,
    required this.cpf,
    required this.telefone,
    required this.email,
    this.perfil = 'Cidadão',
  });
}
