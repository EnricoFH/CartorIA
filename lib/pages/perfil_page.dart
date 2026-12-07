import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/cidadao_cubit.dart';
import '../cubits/documento_cubit.dart';
import '../cubits/solicitacao_cubit.dart';
import '../dados/dados_locais.dart';
import 'formulario_cidadao_page.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key, required this.aoSair});

  final VoidCallback aoSair;

  Future<void> _confirmarExclusao(
    BuildContext context,
    String cidadaoId,
  ) async {
    final mensagens = ScaffoldMessenger.of(context);
    mensagens.removeCurrentSnackBar();
    final cidadaoCubit = context.read<CidadaoCubit>();
    final documentos = context.read<DocumentoCubit>();
    final pedidos = context.read<SolicitacaoCubit>();
    var excluindo = false;
    final resultado = await showDialog<({String? erro})>(
      context: context,
      barrierDismissible: false,
      builder: (contextoDialogo) => StatefulBuilder(
        builder: (context, setState) => PopScope(
          canPop: !excluindo,
          child: AlertDialog(
            title: const Text('Excluir conta?'),
            content: const Text(
              'Seu cadastro será excluído e você perderá o acesso a esta conta.',
            ),
            actions: [
              TextButton(
                onPressed: excluindo
                    ? null
                    : () => Navigator.of(contextoDialogo).pop(),
                child: const Text('Cancelar'),
              ),
              TextButton(
                onPressed: excluindo
                    ? null
                    : () async {
                        if (cidadaoCubit.state?.id != cidadaoId) return;
                        setState(() => excluindo = true);
                        String? erro;
                        try {
                          await documentos.aguardarAlteracoes();
                          erro = await cidadaoCubit.excluirPerfil(
                            temSolicitacoesAtivas: pedidos
                                .temSolicitacoesAtivas(cidadaoId),
                          );
                        } on Exception {
                          erro = 'Não foi possível excluir a conta.';
                        }
                        if (erro == null) {
                          try {
                            await documentos.excluirDaConta(cidadaoId);
                          } on Exception {
                            // A conta já foi excluída e a sessão precisa terminar.
                          }
                        }
                        if (!contextoDialogo.mounted) return;
                        Navigator.of(contextoDialogo).pop((erro: erro));
                      },
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(contextoDialogo).colorScheme.error,
                ),
                child: Text(excluindo ? 'Excluindo…' : 'Confirmar exclusão'),
              ),
            ],
          ),
        ),
      ),
    );
    if (!context.mounted || resultado == null) return;
    final erro = resultado.erro;
    if (erro != null) {
      mensagens.showSnackBar(SnackBar(content: Text(erro)));
      return;
    }

    aoSair();
    mensagens.showSnackBar(const SnackBar(content: Text('Conta excluída.')));
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<CidadaoCubit>();
    final cidadao = cubit.state;
    if (cidadao == null) return const SizedBox.shrink();
    final sincronizador = context.read<DadosLocais?>()?.sincronizador;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Meu perfil', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        if (sincronizador != null)
          OutlinedButton(
            onPressed: () async {
              final sincronizou = await sincronizador.sincronizar();
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    sincronizou
                        ? 'Sincronização concluída.'
                        : 'Sincronização pendente. O app vai tentar novamente.',
                  ),
                ),
              );
            },
            child: const Text('Sincronizar agora'),
          ),
        Card(
          child: Column(
            children: [
              ListTile(title: const Text('Nome'), subtitle: Text(cidadao.nome)),
              ListTile(
                title: const Text('E-mail'),
                subtitle: Text(cidadao.email),
              ),
              if (cidadao.cpf.isNotEmpty)
                ListTile(title: const Text('CPF'), subtitle: Text(cidadao.cpf)),
              if (cidadao.telefone.isNotEmpty)
                ListTile(
                  title: const Text('Telefone'),
                  subtitle: Text(cidadao.telefone),
                ),
              ListTile(
                title: const Text('Perfil'),
                subtitle: Text(cidadao.perfil),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (cubit.podeGerenciarPerfil)
          FilledButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<String>(
                  builder: (_) => FormularioCidadaoPage(cidadao: cidadao),
                ),
              );
            },
            child: const Text('Editar perfil'),
          ),
        OutlinedButton(onPressed: aoSair, child: const Text('Sair da conta')),
        if (cubit.podeGerenciarPerfil)
          TextButton(
            onPressed: () => _confirmarExclusao(context, cidadao.id),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Excluir conta'),
          ),
      ],
    );
  }
}
