import '../models/cidadao.dart';

typedef ContaArmazenada = ({Cidadao cidadao, String sal, String hash});

abstract interface class RepositorioContas {
  Future<ContaArmazenada?> buscarPorEmail(String email);
  Future<String?> cadastrar(ContaArmazenada conta);
  Future<String?> editar(Cidadao cidadao);
  Future<void> excluir(String id);
  Future<void> close();
}

class RepositorioContasEmMemoria implements RepositorioContas {
  final _contas = <String, ContaArmazenada>{};

  @override
  Future<ContaArmazenada?> buscarPorEmail(String email) async {
    for (final conta in _contas.values) {
      if (conta.cidadao.email == email) return conta;
    }
    return null;
  }

  @override
  Future<String?> cadastrar(ContaArmazenada conta) async {
    final cidadao = conta.cidadao;
    if (_contas.values.any((item) => item.cidadao.email == cidadao.email)) {
      return 'Já existe uma conta com esse e-mail.';
    }
    if (_contas.values.any((item) => item.cidadao.cpf == cidadao.cpf)) {
      return 'Já existe um cidadão com esse CPF.';
    }
    _contas[cidadao.id] = conta;
    return null;
  }

  @override
  Future<String?> editar(Cidadao cidadao) async {
    final conta = _contas[cidadao.id];
    if (conta == null) return 'Conta não encontrada.';

    if (_contas.values.any(
      (item) =>
          item.cidadao.email == cidadao.email && item.cidadao.id != cidadao.id,
    )) {
      return 'Já existe uma conta com esse e-mail.';
    }
    _contas[cidadao.id] = (cidadao: cidadao, sal: conta.sal, hash: conta.hash);
    return null;
  }

  @override
  Future<void> excluir(String id) async {
    _contas.remove(id);
  }

  @override
  Future<void> close() async {
    _contas.clear();
  }
}
