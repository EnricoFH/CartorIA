import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../cubits/agendamento_cubit.dart';
import '../cubits/cidadao_cubit.dart';
import '../cubits/documento_cubit.dart';
import '../cubits/solicitacao_cubit.dart';
import '../cubits/solicitacao_state.dart';
import '../models/agendamento.dart';
import '../models/documento.dart';
import '../models/solicitacao.dart';
import 'selecao_documento.dart';

class SolicitacoesPage extends StatelessWidget {
  const SolicitacoesPage({super.key});

  static const tiposCertidao = [
    'Certidão de nascimento',
    'Certidão de casamento',
    'Certidão de óbito',
  ];
  static const procuracao = 'Procuração';
  static const reconhecimentoDeFirma = Solicitacao.reconhecimentoDeFirma;
  static const tiposServico = [
    ...tiposCertidao,
    procuracao,
    reconhecimentoDeFirma,
  ];

  static Future<bool?> abrirFormulario(
    BuildContext context, {
    Solicitacao? solicitacao,
    List<String> tiposPermitidos = tiposServico,
  }) {
    String tipoSelecionado = solicitacao?.tipoServico ?? tiposPermitidos.first;

    final cubit = context.read<SolicitacaoCubit>();
    final biblioteca = context.read<DocumentoCubit>();
    final cidadaoId = context.read<CidadaoCubit>().state?.id;
    final documentos = cidadaoId == null
        ? const <Documento>[]
        : biblioteca.documentosDoCidadao(cidadaoId);
    final porId = {for (final documento in documentos) documento.id: documento};
    final rgs = documentos
        .where((doc) => doc.tipo == TipoDocumento.rg)
        .toList();
    final outros = documentos
        .where((doc) => doc.tipo != TipoDocumento.rg)
        .toList();
    var rgSelecionado = porId[solicitacao?.anexos.rgId];
    var documentoSelecionado = porId[solicitacao?.anexos.documentoId];
    var salvando = false;
    var fotografando = false;
    String? erro;

    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setState) {
            final ocupado = salvando || fotografando;

            Future<void> fotografar({required bool rg}) async {
              if (cidadaoId == null || salvando || fotografando) return;
              setState(() {
                fotografando = true;
                erro = null;
              });
              try {
                final tipo = rg
                    ? TipoDocumento.rg
                    : await escolherTipoDocumento(context, incluirRg: false);
                if (!context.mounted || tipo == null) return;
                final foto = await biblioteca.cadastrarFoto(
                  cidadaoId: cidadaoId,
                  tipo: tipo,
                  origem: ImageSource.camera,
                );
                if (!context.mounted || foto == null) return;
                setState(() {
                  if (rg) {
                    rgs.add(foto);
                    rgSelecionado = foto;
                  } else {
                    outros.add(foto);
                    documentoSelecionado = foto;
                  }
                });
              } on Exception {
                if (context.mounted) {
                  setState(
                    () => erro = 'Não foi possível fotografar o documento.',
                  );
                }
              } finally {
                if (context.mounted) setState(() => fotografando = false);
              }
            }

            return PopScope(
              canPop: !ocupado,
              child: AlertDialog(
                scrollable: true,
                title: Text(
                  solicitacao == null
                      ? 'Nova solicitação'
                      : 'Editar solicitação',
                ),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButton<String>(
                      isExpanded: true,
                      value: tipoSelecionado,
                      items: tiposPermitidos.map((tipo) {
                        return DropdownMenuItem(value: tipo, child: Text(tipo));
                      }).toList(),
                      onChanged: ocupado || tiposPermitidos.length == 1
                          ? null
                          : (valor) {
                              if (valor != null) {
                                setState(() => tipoSelecionado = valor);
                              }
                            },
                    ),
                    const SizedBox(height: 16),
                    _campoAnexo(
                      rotulo: 'Anexar RG',
                      documentos: rgs,
                      selecionado: rgSelecionado,
                      aoSelecionar: (documento) => rgSelecionado = documento,
                      ocupado: ocupado,
                      rotuloCamera: 'Fotografar RG',
                      aoFotografar: () => fotografar(rg: true),
                    ),
                    const SizedBox(height: 16),
                    _campoAnexo(
                      rotulo: 'Anexar documento',
                      documentos: outros,
                      selecionado: documentoSelecionado,
                      aoSelecionar: (documento) =>
                          documentoSelecionado = documento,
                      ocupado: ocupado,
                      rotuloCamera: 'Fotografar documento',
                      aoFotografar: () => fotografar(rg: false),
                    ),
                    if (erro != null) Text(erro!),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: ocupado
                        ? null
                        : () {
                            Navigator.pop(dialogContext);
                          },
                    child: const Text('Cancelar'),
                  ),
                  FilledButton(
                    onPressed: ocupado
                        ? null
                        : () async {
                            setState(() {
                              salvando = true;
                              erro = null;
                            });
                            final anexos = (
                              rgId: rgSelecionado?.id,
                              documentoId: documentoSelecionado?.id,
                            );
                            final resultado = solicitacao == null
                                ? await cubit.cadastrar(
                                    tipoServico: tipoSelecionado,
                                    anexos: anexos,
                                  )
                                : await cubit.editar(
                                    id: solicitacao.id,
                                    tipoServico: tipoSelecionado,
                                    anexos: anexos,
                                  );
                            if (!dialogContext.mounted) return;
                            if (resultado != null) {
                              setState(() {
                                salvando = false;
                                erro = resultado;
                              });
                              return;
                            }

                            Navigator.pop(dialogContext, true);
                          },
                    child: Text(salvando ? 'Salvando…' : 'Salvar'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  static Widget _campoAnexo({
    required String rotulo,
    required List<Documento> documentos,
    required Documento? selecionado,
    required ValueChanged<Documento?> aoSelecionar,
    required bool ocupado,
    required String rotuloCamera,
    required VoidCallback aoFotografar,
  }) {
    final campo = DropdownButtonFormField<Documento>(
      key: ValueKey((rotulo, selecionado?.id)),
      isExpanded: true,
      initialValue: selecionado,
      decoration: InputDecoration(labelText: rotulo),
      hint: const Text('Sem anexo'),
      disabledHint: const Text('Disponível após cadastrar em Documentos'),
      items: [
        const DropdownMenuItem<Documento>(child: Text('Sem anexo')),
        for (final documento in documentos)
          DropdownMenuItem(
            value: documento,
            child: Text(
              '${documento.tipo.rotulo} · ${documento.nome}',
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: ocupado || documentos.isEmpty ? null : aoSelecionar,
    );
    if (!cameraDisponivel) return campo;
    return Row(
      children: [
        Expanded(child: campo),
        IconButton(
          tooltip: rotuloCamera,
          onPressed: ocupado ? null : aoFotografar,
          icon: const Icon(Icons.photo_camera_outlined),
        ),
      ],
    );
  }

  void confirmarExclusao(BuildContext context, Solicitacao solicitacao) {
    final cubit = context.read<SolicitacaoCubit>();
    final agendamento = context.read<AgendamentoCubit>().doPedido(
      solicitacao.id,
    );
    var excluindo = false;
    String? erro;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => StatefulBuilder(
        builder: (_, setState) => PopScope(
          canPop: !excluindo,
          child: AlertDialog(
            title: const Text('Excluir solicitação'),
            content: Text(
              erro ??
                  (agendamento == null
                      ? 'Deseja realmente excluir esta solicitação?'
                      : 'A solicitação e seu agendamento serão removidos.'),
            ),
            actions: [
              TextButton(
                onPressed: excluindo
                    ? null
                    : () {
                        Navigator.pop(dialogContext);
                      },
                child: const Text('Cancelar'),
              ),
              FilledButton(
                onPressed: excluindo
                    ? null
                    : () async {
                        setState(() => excluindo = true);
                        final resultado = await cubit.excluir(solicitacao.id);
                        if (!dialogContext.mounted) return;
                        if (resultado != null) {
                          setState(() {
                            excluindo = false;
                            erro = resultado;
                          });
                          return;
                        }
                        Navigator.pop(dialogContext);
                      },
                child: Text(excluindo ? 'Excluindo…' : 'Excluir'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _agendar(
    BuildContext context,
    Solicitacao solicitacao, {
    Agendamento? atual,
  }) async {
    final agora = DateTime.now();
    final horarioSugerido = atual != null && atual.dataHora.isAfter(agora)
        ? atual.dataHora
        : agora.add(const Duration(hours: 1));
    final data = await showDatePicker(
      context: context,
      initialDate: horarioSugerido,
      firstDate: agora,
      lastDate: DateTime(9999, 12, 31),
      helpText: 'Escolha a data do atendimento',
      cancelText: 'Cancelar',
      confirmText: 'Avançar',
    );
    if (!context.mounted || data == null) return;

    final hora = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(horarioSugerido),
      helpText: 'Escolha o horário do atendimento',
      cancelText: 'Cancelar',
      confirmText: atual == null ? 'Agendar' : 'Reagendar',
      hourLabelText: 'Hora',
      minuteLabelText: 'Minuto',
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (!context.mounted || hora == null) return;

    final dataHora = DateTime(
      data.year,
      data.month,
      data.day,
      hora.hour,
      hora.minute,
    );
    final cubit = context.read<SolicitacaoCubit>();
    final erro = await (atual == null
        ? cubit.agendarAtendimento(solicitacao.id, dataHora)
        : cubit.reagendarAtendimento(solicitacao.id, dataHora));
    if (context.mounted && erro != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(erro)));
    }
  }

  Future<void> _cancelarAgendamento(
    BuildContext context,
    Solicitacao solicitacao,
  ) async {
    final confirmou = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cancelar agendamento?'),
        content: const Text(
          'Você poderá escolher outro horário para este pedido.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Manter agendamento'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Confirmar cancelamento'),
          ),
        ],
      ),
    );
    if (!context.mounted || confirmou != true) return;

    final erro = await context.read<SolicitacaoCubit>().cancelarAgendamento(
      solicitacao.id,
    );
    if (context.mounted && erro != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(erro)));
    }
  }

  String _resumoAgendamento(BuildContext context, Agendamento agendamento) {
    final data = agendamento.dataHora;
    final dia = data.day.toString().padLeft(2, '0');
    final mes = data.month.toString().padLeft(2, '0');
    final horario = MaterialLocalizations.of(context).formatTimeOfDay(
      TimeOfDay.fromDateTime(data),
      alwaysUse24HourFormat: true,
    );
    return 'Atendimento em $dia/$mes/${data.year} às $horario';
  }

  @override
  Widget build(BuildContext context) {
    final cidadaoId = context.watch<CidadaoCubit>().state?.id;
    final biblioteca = context.watch<DocumentoCubit>();
    final agendamentos = context.watch<AgendamentoCubit>();
    final documentos = {
      if (cidadaoId != null)
        for (final documento in biblioteca.documentosDoCidadao(cidadaoId))
          documento.id: documento,
    };
    return Scaffold(
      body: BlocConsumer<SolicitacaoCubit, SolicitacaoState>(
        listener: (context, state) {
          if (state is SolicitacaoErro) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.mensagem)));

            context.read<SolicitacaoCubit>().listar();
          }
        },
        builder: (context, state) {
          if (state is SolicitacaoInicial || state is SolicitacaoCarregando) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is SolicitacaoCarregada) {
            if (state.solicitacoes.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.description_outlined,
                      size: 64,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 16),
                    Text('Nenhuma solicitação cadastrada'),
                  ],
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.solicitacoes.length,
              itemBuilder: (context, index) {
                final solicitacao = state.solicitacoes[index];
                final rg = documentos[solicitacao.anexos.rgId];
                final documento = documentos[solicitacao.anexos.documentoId];
                final agendamento = agendamentos.doPedido(solicitacao.id);
                final temAgendamentoAtivo = agendamento?.ativo == true;

                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.description_outlined),
                    title: Text(solicitacao.tipoServico),
                    isThreeLine:
                        rg != null || documento != null || agendamento != null,
                    subtitle: Text(
                      [
                        solicitacao.status,
                        if (rg != null) 'RG: ${rg.nome}',
                        if (documento != null)
                          '${documento.tipo.rotulo}: ${documento.nome}',
                        if (agendamento != null) ...[
                          _resumoAgendamento(context, agendamento),
                          agendamento.status,
                        ],
                      ].join('\n'),
                    ),
                    trailing: PopupMenuButton<String>(
                      enabled: solicitacao.status == 'Rascunho',
                      onSelected: (opcao) {
                        if (opcao == 'editar') {
                          abrirFormulario(
                            context,
                            solicitacao: solicitacao,
                            tiposPermitidos: temAgendamentoAtivo
                                ? [solicitacao.tipoServico]
                                : tiposServico,
                          );
                        }

                        if (opcao == 'excluir') {
                          confirmarExclusao(context, solicitacao);
                        }

                        if (opcao == 'agendar') {
                          _agendar(context, solicitacao);
                        }
                        if (opcao == 'reagendar') {
                          _agendar(context, solicitacao, atual: agendamento);
                        }
                        if (opcao == 'cancelarAgendamento') {
                          _cancelarAgendamento(context, solicitacao);
                        }
                      },
                      itemBuilder: (context) => [
                        if (solicitacao.permiteAgendar)
                          if (temAgendamentoAtivo) ...[
                            const PopupMenuItem(
                              value: 'reagendar',
                              child: Text('Reagendar atendimento'),
                            ),
                            const PopupMenuItem(
                              value: 'cancelarAgendamento',
                              child: Text('Cancelar agendamento'),
                            ),
                          ] else
                            const PopupMenuItem(
                              value: 'agendar',
                              child: Text('Agendar atendimento'),
                            ),
                        const PopupMenuItem(
                          value: 'editar',
                          child: Text('Editar'),
                        ),
                        const PopupMenuItem(
                          value: 'excluir',
                          child: Text('Excluir'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }

          return const Center(
            child: Text('Não foi possível carregar os dados.'),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => abrirFormulario(context),
        icon: const Icon(Icons.add),
        label: const Text('Nova solicitação'),
      ),
    );
  }
}
