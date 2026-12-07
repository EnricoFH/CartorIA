import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/cidadao_cubit.dart';
import '../cubits/documento_cubit.dart';
import '../cubits/solicitacao_cubit.dart';
import '../models/documento.dart';
import 'selecao_documento.dart';

enum _AcaoDocumento { substituir, excluir }

class DocumentosPage extends StatefulWidget {
  const DocumentosPage({super.key});

  @override
  State<DocumentosPage> createState() => _DocumentosPageState();
}

class _DocumentosPageState extends State<DocumentosPage> {
  bool _ocupado = false;

  Future<void> _executar(Future<void> Function() acao, String erro) async {
    if (_ocupado) return;
    setState(() => _ocupado = true);

    try {
      await acao();
    } on Exception {
      if (mounted) _mostrarMensagem(erro);
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  void _mostrarMensagem(String mensagem) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.removeCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(mensagem)));
  }

  Future<void> _adicionar(String cidadaoId) async {
    final tipo = await escolherTipoDocumento(context);
    if (!mounted || tipo == null) return;
    final origem = await escolherOrigemDaFoto(context);
    if (!mounted || origem == null) return;

    await context.read<DocumentoCubit>().cadastrarFoto(
      cidadaoId: cidadaoId,
      tipo: tipo,
      origem: origem,
    );
  }

  Future<void> _substituir(Documento documento) async {
    final origem = await escolherOrigemDaFoto(context);
    if (!mounted || origem == null) return;
    await context.read<DocumentoCubit>().substituirFoto(documento, origem);
  }

  Future<void> _excluir(Documento documento) async {
    const mensagemEmUso =
        'Remova o anexo dos pedidos ativos antes de excluir este documento.';
    final pedidos = context.read<SolicitacaoCubit>();
    if (pedidos.documentoEmUso(documento)) {
      _mostrarMensagem(mensagemEmUso);
      return;
    }

    final confirmou = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Excluir documento?'),
        content: Text(
          'A foto de ${documento.tipo.rotulo} será removida da sua biblioteca.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
    if (!mounted || confirmou != true) return;

    final emUso = pedidos.documentoEmUso(documento);
    final excluiu = await context.read<DocumentoCubit>().excluir(
      documento,
      emUso: emUso,
    );
    if (mounted && !excluiu && emUso) {
      _mostrarMensagem(mensagemEmUso);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cidadao = context.watch<CidadaoCubit>().state;
    if (cidadao == null) return const SizedBox.shrink();

    final documentos = context
        .watch<DocumentoCubit>()
        .documentosDoCidadao(cidadao.id)
        .toList();

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Text(
              'Meus documentos',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          Expanded(
            child: documentos.isEmpty
                ? const Center(child: Text('Nenhum documento cadastrado.'))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                    itemCount: documentos.length,
                    itemBuilder: (context, index) {
                      final documento = documentos[index];
                      return Card(
                        child: ListTile(
                          leading: const Icon(Icons.image_outlined),
                          title: Text(documento.tipo.rotulo),
                          subtitle: Text(documento.nome),
                          trailing: PopupMenuButton<_AcaoDocumento>(
                            enabled: !_ocupado,
                            tooltip: 'Opções do documento',
                            onSelected: (acao) {
                              switch (acao) {
                                case _AcaoDocumento.substituir:
                                  _executar(
                                    () => _substituir(documento),
                                    'Não foi possível substituir a foto.',
                                  );
                                case _AcaoDocumento.excluir:
                                  _executar(
                                    () => _excluir(documento),
                                    'Não foi possível excluir o documento.',
                                  );
                              }
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(
                                value: _AcaoDocumento.substituir,
                                child: Text('Substituir foto'),
                              ),
                              PopupMenuItem(
                                value: _AcaoDocumento.excluir,
                                child: Text('Excluir documento'),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _ocupado
            ? null
            : () => _executar(
                () => _adicionar(cidadao.id),
                'Não foi possível adicionar a imagem.',
              ),
        icon: const Icon(Icons.add_photo_alternate_outlined),
        label: const Text('Adicionar documentos'),
      ),
    );
  }
}
