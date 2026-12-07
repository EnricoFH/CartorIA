import 'package:cryptography/cryptography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cartoria/cubits/agendamento_cubit.dart';
import 'package:cartoria/cubits/cidadao_cubit.dart';
import 'package:cartoria/cubits/documento_cubit.dart';
import 'package:cartoria/cubits/solicitacao_cubit.dart';
import 'package:cartoria/dados/dados_locais.dart';
import 'package:cartoria/dados/repositorio_contas.dart';
import 'package:cartoria/dados/repositorio_documentos.dart';
import 'package:cartoria/dados/repositorio_solicitacoes.dart';
import 'package:cartoria/dados/senha_local.dart';
import 'package:cartoria/main.dart' as app;
import 'package:cartoria/models/agendamento.dart';
import 'package:cartoria/models/documento.dart';
import 'package:cartoria/models/solicitacao.dart';

void main() {
  testWidgets('Verifica a tela de login', (tester) async {
    await tester.pumpWidget(const app.CartorIA());

    expect(find.text('CartorIA'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);
  });

  testWidgets('Reutiliza na solicitação os documentos da conta ativa', (
    tester,
  ) async {
    final imagens = <XFile?>[
      null,
      XFile('rg.png'),
      XFile('contrato.png'),
      null,
      XFile('rg-atualizado.png'),
      XFile('contrato-camera.png'),
      XFile('rg-camera.png'),
    ];
    final origens = <ImageSource>[];
    final arquivosRemovidos = <String>[];
    var falharAoExcluirContrato = true;
    final repositorio = RepositorioDocumentosEmMemoria();
    await repositorio.salvarDocumento(
      Documento(
        id: 'privado',
        cidadaoId: 'outra-conta',
        tipo: TipoDocumento.rg,
        nome: 'privado.png',
        arquivo: XFile('privado.png'),
      ),
    );
    final documentos = DocumentoCubit(
      repositorio: repositorio,
      selecionarImagem: (origem) async {
        origens.add(origem);
        return imagens.removeAt(0);
      },
      guardarImagem: (imagem) async => XFile('app/${imagem.name}'),
      removerImagem: (arquivo) async {
        if (arquivo.path == 'app/contrato.png' && falharAoExcluirContrato) {
          falharAoExcluirContrato = false;
          throw Exception('Falha ao remover a cópia');
        }
        arquivosRemovidos.add(arquivo.path);
      },
    );
    final agendamentos = AgendamentoCubit();
    final pedidos = SolicitacaoCubit(
      documentos,
      agendamentos,
      RepositorioSolicitacoesEmMemoria(),
    );
    final cidadaos = CidadaoCubit(RepositorioContasEmMemoria());
    addTearDown(pedidos.close);
    addTearDown(documentos.close);
    addTearDown(agendamentos.close);
    addTearDown(cidadaos.close);
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider.value(value: pedidos),
          BlocProvider.value(value: documentos),
          BlocProvider.value(value: agendamentos),
          BlocProvider.value(value: cidadaos),
        ],
        child: const app.CartorIA(),
      ),
    );
    await preencherLogin(tester, 'admin@admin.com', 'admin');

    Future<void> tocar(String texto) async {
      final alvo = find.text(texto).last;
      await tester.ensureVisible(alvo);
      await tester.pumpAndSettle();
      await tester.tap(alvo);
      await tester.pumpAndSettle();
    }

    await tocar('Documentos');
    expect(find.text('Nenhum documento cadastrado.'), findsOneWidget);
    await tocar('Adicionar documentos');
    for (final tipo in TipoDocumento.values) {
      expect(find.text(tipo.rotulo), findsOneWidget);
    }
    await tocar('RG');
    await tocar('Galeria');
    expect(find.text('Nenhum documento cadastrado.'), findsOneWidget);

    await tocar('Adicionar documentos');
    await tocar('RG');
    await tocar('Câmera');
    await tocar('Adicionar documentos');
    await tocar('Contrato');
    await tocar('Galeria');
    expect(find.text('rg.png'), findsOneWidget);
    expect(find.text('contrato.png'), findsOneWidget);
    expect(find.text('privado.png'), findsNothing);
    expect(
      documentos.documentosDoCidadao('admin').last.arquivo.path,
      'app/contrato.png',
    );

    await tocar('Início');
    await tocar('Solicitar certidão');
    final seletores = find.byType(DropdownButtonFormField<Documento>);

    Future<void> abrirSeletor(int indice) async {
      await tester.ensureVisible(seletores.at(indice));
      await tester.pumpAndSettle();
      await tester.tap(seletores.at(indice));
      await tester.pumpAndSettle();
    }

    await abrirSeletor(0);
    expect(find.text('Contrato · contrato.png'), findsNothing);
    expect(find.text('RG · privado.png'), findsNothing);
    await tocar('RG · rg.png');
    await abrirSeletor(1);
    expect(find.text('RG · rg.png'), findsOneWidget);
    await tocar('Contrato · contrato.png');
    await tocar('Salvar');
    expect(find.textContaining('RG: rg.png'), findsOneWidget);
    expect(find.textContaining('Contrato: contrato.png'), findsOneWidget);

    Future<void> editarPedido() async {
      await tester.tap(find.byType(PopupMenuButton<String>));
      await tester.pumpAndSettle();
      await tocar('Editar');
    }

    await editarPedido();
    await abrirSeletor(0);
    await tocar('Sem anexo');
    await tocar('Salvar');
    expect(find.textContaining('RG: rg.png'), findsNothing);
    expect(find.textContaining('Contrato: contrato.png'), findsOneWidget);

    await editarPedido();
    await abrirSeletor(0);
    await tocar('RG · rg.png');
    await abrirSeletor(1);
    await tocar('Sem anexo');
    await tocar('Salvar');
    expect(find.textContaining('RG: rg.png'), findsOneWidget);
    expect(find.textContaining('Contrato: contrato.png'), findsNothing);

    await tocar('Documentos');
    expect(find.text('rg.png'), findsOneWidget);
    expect(find.text('contrato.png'), findsOneWidget);

    Future<void> abrirAcoesDoDocumento(String nome) async {
      final cartao = find.ancestor(
        of: find.text(nome),
        matching: find.byType(ListTile),
      );
      await tester.tap(
        find.descendant(
          of: cartao,
          matching: find.byTooltip('Opções do documento'),
        ),
      );
      await tester.pumpAndSettle();
    }

    await abrirAcoesDoDocumento('rg.png');
    await tocar('Excluir documento');
    expect(
      find.textContaining('Remova o anexo dos pedidos ativos'),
      findsOneWidget,
    );
    expect(find.text('rg.png'), findsOneWidget);
    expect(arquivosRemovidos, isEmpty);

    await abrirAcoesDoDocumento('rg.png');
    await tocar('Substituir foto');
    await tocar('Câmera');
    expect(find.text('rg.png'), findsOneWidget);
    expect(arquivosRemovidos, isEmpty);
    await abrirAcoesDoDocumento('rg.png');
    await tocar('Substituir foto');
    await tocar('Câmera');
    expect(find.text('rg-atualizado.png'), findsOneWidget);
    expect(find.text('rg.png'), findsNothing);
    expect(arquivosRemovidos, ['app/rg.png']);

    await tocar('Pedidos');
    expect(find.textContaining('RG: rg-atualizado.png'), findsOneWidget);
    await tocar('Documentos');
    await abrirAcoesDoDocumento('contrato.png');
    await tocar('Excluir documento');
    await tocar('Cancelar');
    expect(find.text('contrato.png'), findsOneWidget);

    await abrirAcoesDoDocumento('contrato.png');
    await tocar('Excluir documento');
    await tocar('Excluir');
    expect(find.text('Não foi possível excluir o documento.'), findsOneWidget);
    expect(find.text('contrato.png'), findsOneWidget);

    await abrirAcoesDoDocumento('contrato.png');
    await tocar('Excluir documento');
    await tocar('Excluir');
    expect(find.text('contrato.png'), findsNothing);
    expect(arquivosRemovidos, ['app/rg.png', 'app/contrato.png']);

    Future<void> fotografar(String botao) async {
      final alvo = find.byTooltip(botao);
      await tester.ensureVisible(alvo);
      await tester.pumpAndSettle();
      await tester.tap(alvo);
      await tester.pumpAndSettle();
    }

    await tocar('Pedidos');
    await editarPedido();
    await fotografar('Fotografar documento');
    expect(find.text('RG'), findsNothing);
    await tocar('Contrato');
    await tocar('Salvar');
    expect(
      find.textContaining('Contrato: contrato-camera.png'),
      findsOneWidget,
    );

    await tocar('Nova solicitação');
    await fotografar('Fotografar RG');
    await tocar('Salvar');
    expect(find.textContaining('RG: rg-camera.png'), findsOneWidget);
    expect(origens, [
      ImageSource.gallery,
      ImageSource.camera,
      ImageSource.gallery,
      ImageSource.camera,
      ImageSource.camera,
      ImageSource.camera,
      ImageSource.camera,
    ]);
  });

  testWidgets(
    'Agenda, reagenda e cancela no pedido de reconhecimento de firma',
    (tester) async {
      await entrarNoApp(tester);

      Future<void> tocar(String texto) async {
        final alvo = find.text(texto);
        await tester.ensureVisible(alvo);
        await tester.pumpAndSettle();
        await tester.tap(alvo);
        await tester.pumpAndSettle();
      }

      Future<void> abrirMenu(String tipoServico) async {
        final pedido = find.ancestor(
          of: find.text(tipoServico),
          matching: find.byType(ListTile),
        );
        await tester.tap(
          find.descendant(
            of: pedido,
            matching: find.byType(PopupMenuButton<String>),
          ),
        );
        await tester.pumpAndSettle();
      }

      await tocar('Reconhecimento de firma');
      await tocar('Salvar');
      await tocar('Nova solicitação');
      await tocar('Salvar');
      await abrirMenu('Certidão de nascimento');
      expect(find.text('Agendar atendimento'), findsNothing);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      await abrirMenu('Reconhecimento de firma');
      await tocar('Agendar atendimento');
      await tocar('Cancelar');
      expect(find.textContaining('Pendente de confirmação'), findsNothing);

      await abrirMenu('Reconhecimento de firma');
      await tocar('Agendar atendimento');
      await tocar('Avançar');
      await tocar('Agendar');
      final horario = find.textContaining('Pendente de confirmação');
      expect(horario, findsOneWidget);
      expect(find.textContaining('Atendimento em'), findsOneWidget);
      final agendamentos = tester.element(horario).read<AgendamentoCubit>();
      expect(
        agendamentos.state.single.dataHora.isAfter(DateTime.now()),
        isTrue,
      );

      await abrirMenu('Reconhecimento de firma');
      expect(find.text('Agendar atendimento'), findsNothing);
      await tocar('Editar');
      final servico = tester.widget<DropdownButton<String>>(
        find.byType(DropdownButton<String>),
      );
      expect(servico.onChanged, isNull);
      await tocar('Cancelar');

      final original = agendamentos.state.single;
      await abrirMenu('Reconhecimento de firma');
      await tocar('Reagendar atendimento');
      final seletorData = find.byType(DatePickerDialog);
      expect(
        tester.widget<DatePickerDialog>(seletorData).initialDate,
        DateUtils.dateOnly(original.dataHora),
      );
      final novaData = original.dataHora.add(const Duration(days: 1));
      Navigator.of(tester.element(seletorData))
          .pop(DateUtils.dateOnly(novaData));
      await tester.pumpAndSettle();
      await tocar('Reagendar');
      expect(agendamentos.state.single.id, original.id);
      expect(agendamentos.state.single.dataHora, novaData);
      expect(horario, findsOneWidget);

      await abrirMenu('Reconhecimento de firma');
      await tocar('Cancelar agendamento');
      await tocar('Manter agendamento');
      expect(agendamentos.state.single.status, Agendamento.pendente);

      await abrirMenu('Reconhecimento de firma');
      await tocar('Cancelar agendamento');
      await tocar('Confirmar cancelamento');
      expect(find.textContaining('Cancelado'), findsOneWidget);
      expect(agendamentos.state.single.status, Agendamento.cancelado);
      expect(find.text('Reconhecimento de firma'), findsOneWidget);

      await abrirMenu('Reconhecimento de firma');
      expect(find.text('Reagendar atendimento'), findsNothing);
      await tocar('Agendar atendimento');
      await tocar('Avançar');
      await tocar('Agendar');
      expect(agendamentos.state, hasLength(2));
      expect(agendamentos.state.last.status, Agendamento.pendente);
      expect(agendamentos.state.last.id, isNot(original.id));
      expect(horario, findsOneWidget);

      await abrirMenu('Reconhecimento de firma');
      await tocar('Excluir');
      expect(
        find.text('A solicitação e seu agendamento serão removidos.'),
        findsOneWidget,
      );
      await tocar('Excluir');
      expect(agendamentos.state, isEmpty);
      expect(find.text('Certidão de nascimento'), findsOneWidget);
    },
  );

  test('Agendamento recusa data passada e duplicata no mesmo pedido', () async {
    final cubit = AgendamentoCubit();
    addTearDown(cubit.close);
    final agora = DateTime.now();
    final pedido = Solicitacao(
      id: 'pedido',
      cidadaoId: 'cidadao',
      tipoServico: Solicitacao.reconhecimentoDeFirma,
      criadoEm: agora,
      atualizadoEm: agora,
    );
    expect(
      await cubit.agendar(pedido, agora.subtract(const Duration(hours: 1))),
      isNotNull,
    );
    expect(cubit.state, isEmpty);
    expect(
      await cubit.agendar(pedido, agora.add(const Duration(hours: 1))),
      isNull,
    );
    expect(
      await cubit.agendar(pedido, agora.add(const Duration(hours: 2))),
      isNotNull,
    );
    expect(cubit.state, hasLength(1));
    final original = cubit.state.single;
    expect(
      await cubit.reagendar(pedido, agora.subtract(const Duration(hours: 1))),
      isNotNull,
    );
    expect(cubit.state.single, same(original));
    expect(await cubit.cancelar(pedido), isNull);
    expect(
      await cubit.reagendar(pedido, agora.add(const Duration(hours: 2))),
      isNotNull,
    );
  });

  testWidgets('Gerencia solicitações e mantém a lista ao trocar de aba', (
    tester,
  ) async {
    await entrarNoApp(tester);
    await tester.tap(find.text('Pedidos'));
    await tester.pumpAndSettle();

    expect(find.text('Nenhuma solicitação cadastrada'), findsOneWidget);

    Future<void> tocarTexto(String texto) async {
      await tester.tap(find.text(texto));
      await tester.pumpAndSettle();
    }

    Future<void> selecionarServico(String servico) async {
      await tester.tap(find.byType(DropdownButton<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text(servico).last);
      await tester.pumpAndSettle();
    }

    Future<void> abrirMenu(String servico) async {
      final pedido = find.ancestor(
        of: find.text(servico),
        matching: find.byType(ListTile),
      );
      await tester.tap(
        find.descendant(
          of: pedido,
          matching: find.byType(PopupMenuButton<String>),
        ),
      );
      await tester.pumpAndSettle();
    }

    await tocarTexto('Nova solicitação');
    final seletorPedidos = tester.widget<DropdownButton<String>>(
      find.byType(DropdownButton<String>),
    );
    expect(seletorPedidos.items, hasLength(5));
    await tocarTexto('Salvar');
    await tocarTexto('Nova solicitação');
    await selecionarServico('Procuração');
    await tocarTexto('Salvar');
    expect(find.text('Certidão de nascimento'), findsOneWidget);
    expect(find.text('Procuração'), findsOneWidget);
    expect(find.text('Rascunho'), findsNWidgets(2));

    await abrirMenu('Certidão de nascimento');
    await tocarTexto('Editar');
    await selecionarServico('Certidão de casamento');
    await tocarTexto('Salvar');
    expect(find.text('Certidão de nascimento'), findsNothing);
    expect(find.text('Certidão de casamento'), findsOneWidget);

    await abrirMenu('Procuração');
    await tocarTexto('Excluir');
    await tocarTexto('Excluir');
    expect(find.text('Procuração'), findsNothing);

    await tocarTexto('Documentos');
    expect(find.text('Meus documentos'), findsOneWidget);
    await tocarTexto('Perfil');
    expect(find.text('Meu perfil'), findsOneWidget);
    await tocarTexto('Pedidos');
    expect(find.text('Certidão de casamento'), findsOneWidget);
    expect(find.text('Procuração'), findsNothing);
  });

  testWidgets('Cria uma solicitação a partir dos serviços do Início', (
    tester,
  ) async {
    await entrarNoApp(tester);
    final seletor = find.byType(DropdownButton<String>);

    for (final servico in ['Procuração', 'Reconhecimento de firma']) {
      final cartao = find.text(servico);
      await tester.ensureVisible(cartao);
      await tester.tap(cartao);
      await tester.pumpAndSettle();
      final campo = tester.widget<DropdownButton<String>>(seletor);
      expect(campo.value, servico);
      expect(campo.items!.map((item) => item.value), [servico]);
      expect(campo.onChanged, isNull);
      await tester.tap(find.text('Cancelar'));
      await tester.pumpAndSettle();
      expect(find.text('Serviços disponíveis'), findsOneWidget);
    }

    final cartaoCertidao = find.text('Solicitar certidão');
    await tester.ensureVisible(cartaoCertidao);
    await tester.tap(cartaoCertidao);
    await tester.pumpAndSettle();
    final campoCertidao = tester.widget<DropdownButton<String>>(seletor);
    expect(campoCertidao.value, 'Certidão de nascimento');
    expect(campoCertidao.items!.map((item) => item.value), [
      'Certidão de nascimento',
      'Certidão de casamento',
      'Certidão de óbito',
    ]);
    await tester.tap(seletor);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Certidão de óbito').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();

    expect(find.text('Certidão de óbito'), findsOneWidget);
    expect(find.text('Rascunho'), findsOneWidget);
    expect(find.text('Serviços disponíveis'), findsNothing);
  });

  testWidgets('Gerencia a própria conta e protege os pedidos da sessão', (
    tester,
  ) async {
    await montarAppDeTeste(tester);
    await tester.pumpAndSettle();

    Future<void> tocar(String texto) async {
      final alvo = find.text(texto);
      await tester.ensureVisible(alvo);
      await tester.pumpAndSettle();
      await tester.tap(alvo);
      await tester.pumpAndSettle();
    }

    await preencherLogin(tester, 'teste@exemplo.com', 'senha-ficticia');
    expect(find.text('E-mail ou senha incorretos.'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);

    await tocar('Cadastre-se');
    final criarConta = find.widgetWithText(FilledButton, 'Criar conta');
    await tester.ensureVisible(criarConta);
    await tester.tap(criarConta);
    await tester.pumpAndSettle();
    expect(find.text('Preencha este campo.'), findsNWidgets(3));
    expect(
      find.text('Informe 11 dígitos, sem pontos ou traço.'),
      findsOneWidget,
    );
    expect(find.text('Informe um e-mail válido.'), findsOneWidget);

    final campos = find.byType(TextFormField);
    await tester.enterText(campos.at(0), 'Cidadão de teste');
    await tester.enterText(campos.at(1), '00000000000');
    await tester.enterText(campos.at(2), '(00) 00000-0000');
    await tester.enterText(campos.at(3), 'cidadao@exemplo.com');
    await tester.enterText(campos.at(4), 'senha-ficticia');
    await tester.ensureVisible(criarConta);
    await tester.tap(criarConta);
    await tester.pumpAndSettle();

    await preencherLogin(tester, 'cidadao@exemplo.com', 'senha-errada');
    expect(find.text('Entrar'), findsOneWidget);
    await preencherLogin(tester, 'cidadao@exemplo.com', 'senha-ficticia');
    await tocar('Perfil');
    expect(find.text('Meu perfil'), findsOneWidget);
    expect(find.text('Cidadão de teste'), findsOneWidget);
    expect(find.text('cidadao@exemplo.com'), findsOneWidget);
    expect(find.text('00000000000'), findsOneWidget);
    expect(find.text('(00) 00000-0000'), findsOneWidget);
    expect(find.text('Cidadãos'), findsNothing);
    expect(find.text('senha-ficticia'), findsNothing);

    await tocar('Pedidos');
    await tocar('Nova solicitação');
    await tocar('Salvar');
    expect(find.text('Certidão de nascimento'), findsOneWidget);
    await tocar('Perfil');
    await tocar('Editar perfil');
    final camposEdicao = find.byType(TextFormField);
    expect(camposEdicao, findsNWidgets(3));
    expect(
      find.widgetWithText(TextFormField, 'Cidadão de teste'),
      findsOneWidget,
    );
    expect(
      find.widgetWithText(TextFormField, '(00) 00000-0000'),
      findsOneWidget,
    );
    expect(
      find.widgetWithText(TextFormField, 'cidadao@exemplo.com'),
      findsOneWidget,
    );

    await tester.enterText(camposEdicao.at(2), 'admin@admin.com');
    await tocar('Salvar alterações');
    expect(find.text('Já existe uma conta com esse e-mail.'), findsOneWidget);

    await tester.enterText(camposEdicao.at(0), 'Cidadão atualizado');
    await tester.enterText(camposEdicao.at(1), '(00) 00000-0001');
    await tester.enterText(camposEdicao.at(2), 'novo@exemplo.com');
    await tocar('Salvar alterações');
    expect(find.text('Cidadão atualizado'), findsOneWidget);
    expect(find.text('(00) 00000-0001'), findsOneWidget);
    expect(find.text('novo@exemplo.com'), findsOneWidget);
    expect(find.text('00000000000'), findsOneWidget);

    await tocar('Sair da conta');
    await preencherLogin(tester, 'admin@admin.com', 'admin');
    await tocar('Perfil');
    expect(find.text('admin@admin.com'), findsOneWidget);
    expect(find.text('Cidadão atualizado'), findsNothing);
    expect(find.text('Editar perfil'), findsNothing);
    expect(find.text('Excluir conta'), findsNothing);
    await tocar('Pedidos');
    expect(find.text('Nenhuma solicitação cadastrada'), findsOneWidget);
    await tocar('Nova solicitação');
    await tocar('Salvar');
    await tocar('Perfil');
    await tocar('Sair da conta');
    await preencherLogin(tester, 'cidadao@exemplo.com', 'senha-ficticia');
    expect(find.text('E-mail ou senha incorretos.'), findsOneWidget);
    await preencherLogin(tester, 'novo@exemplo.com', 'senha-ficticia');
    await tocar('Pedidos');
    expect(find.text('Certidão de nascimento'), findsOneWidget);

    Future<void> abrirExclusao() async {
      await tester.scrollUntilVisible(find.text('Excluir conta'), 100);
      await tocar('Excluir conta');
    }

    await tocar('Perfil');
    await abrirExclusao();
    await tocar('Confirmar exclusão');
    expect(
      find.textContaining('Você ainda tem solicitações ativas'),
      findsOneWidget,
    );
    expect(find.text('Excluir conta'), findsOneWidget);

    await tocar('Pedidos');
    await tester.tap(find.byType(PopupMenuButton<String>));
    await tester.pumpAndSettle();
    await tocar('Excluir');
    await tocar('Excluir');
    expect(find.text('Nenhuma solicitação cadastrada'), findsOneWidget);

    await tocar('Perfil');
    await abrirExclusao();
    await tocar('Cancelar');
    expect(find.text('Excluir conta'), findsOneWidget);

    await abrirExclusao();
    await tocar('Confirmar exclusão');
    expect(find.text('Conta excluída.'), findsOneWidget);
    await preencherLogin(tester, 'novo@exemplo.com', 'senha-ficticia');
    expect(find.text('E-mail ou senha incorretos.'), findsOneWidget);
  });
}

Future<void> entrarNoApp(WidgetTester tester) async {
  await montarAppDeTeste(tester);
  await preencherLogin(tester, 'admin@admin.com', 'admin');
}

Future<void> montarAppDeTeste(WidgetTester tester) async {
  await tester.pumpWidget(
    app.criarApp(
      dados: criarDadosLocais(),
      senhaLocal: const SenhaLocal(derivar: derivarSenhaDeTeste),
    ),
  );
  await tester.pumpAndSettle();
}

Future<List<int>> derivarSenhaDeTeste(DadosDerivacao entrada) async {
  final hash = await Sha256().hash([
    ...entrada.senha.codeUnits,
    0,
    ...entrada.sal.codeUnits,
  ]);
  return hash.bytes;
}

Future<void> preencherLogin(
  WidgetTester tester,
  String email,
  String senha,
) async {
  final campos = find.byType(TextField);
  await tester.enterText(campos.at(0), email);
  await tester.enterText(campos.at(1), senha);
  await tester.ensureVisible(find.text('Entrar'));
  await tester.tap(find.text('Entrar'));
  await tester.pumpAndSettle();
}
