import 'package:flutter_bloc/flutter_bloc.dart';

import '../dados/id_local.dart';
import '../dados/repositorio_contas.dart';
import '../dados/senha_local.dart';
import '../models/cidadao.dart';

class CidadaoCubit extends Cubit<Cidadao?> {
  CidadaoCubit(this._contas, [this._senhaLocal = const SenhaLocal()])
    : super(null);

  final RepositorioContas _contas;
  final SenhaLocal _senhaLocal;

  static const _admin = Cidadao(
    id: Cidadao.idDemonstracao,
    nome: 'Administrador',
    cpf: '',
    telefone: '',
    email: 'admin@admin.com',
    perfil: 'Administrador',
  );
  bool get podeGerenciarPerfil => state != null && state?.id != _admin.id;

  Future<String?> cadastrar({
    required String nome,
    required String cpf,
    required String telefone,
    required String email,
    required String senha,
  }) async {
    final emailNormalizado = email.trim().toLowerCase();
    if (emailNormalizado == _admin.email) {
      return 'Já existe uma conta com esse e-mail.';
    }

    final cidadao = Cidadao(
      id: gerarIdLocal(),
      nome: nome,
      cpf: cpf,
      telefone: telefone,
      email: emailNormalizado,
    );
    final credencial = await _senhaLocal.gerar(senha);
    return _contas.cadastrar((
      cidadao: cidadao,
      sal: credencial.sal,
      hash: credencial.hash,
    ));
  }

  Future<Cidadao?> entrar(String email, String senha) async {
    final emailNormalizado = email.trim().toLowerCase();
    if (emailNormalizado == _admin.email) {
      if (senha != 'admin') return null;
      emit(_admin);
      return _admin;
    }

    final conta = await _contas.buscarPorEmail(emailNormalizado);
    if (conta == null) return null;
    final senhaCorreta = await _senhaLocal.conferir(
      senha,
      conta.sal,
      conta.hash,
    );
    if (!senhaCorreta || isClosed) return null;

    emit(conta.cidadao);
    return conta.cidadao;
  }

  Future<String?> editarPerfil({
    required String nome,
    required String telefone,
    required String email,
  }) async {
    final atual = state;
    if (atual == null || atual.id == _admin.id) {
      return 'Esta conta não pode ser editada.';
    }

    final emailNormalizado = email.trim().toLowerCase();
    if (emailNormalizado == _admin.email) {
      return 'Já existe uma conta com esse e-mail.';
    }

    final atualizado = Cidadao(
      id: atual.id,
      nome: nome,
      cpf: atual.cpf,
      telefone: telefone,
      email: emailNormalizado,
      perfil: atual.perfil,
    );
    final erro = await _contas.editar(atualizado);
    if (erro == null && !isClosed && state?.id == atual.id) emit(atualizado);
    return erro;
  }

  Future<String?> excluirPerfil({required bool temSolicitacoesAtivas}) async {
    final atual = state;
    if (atual == null || atual.id == _admin.id) {
      return 'Esta conta não pode ser excluída.';
    }

    if (temSolicitacoesAtivas) {
      return 'Você ainda tem solicitações ativas. Resolva seus pedidos antes de excluir a conta.';
    }

    await _contas.excluir(atual.id);
    if (!isClosed && state?.id == atual.id) sair();
    return null;
  }

  void sair() {
    emit(null);
  }
}
