import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubits/agendamento_cubit.dart';
import 'cubits/cidadao_cubit.dart';
import 'cubits/documento_cubit.dart';
import 'cubits/solicitacao_cubit.dart';
import 'dados/dados_locais.dart';
import 'dados/dados_locais.dart'
    if (dart.library.io) 'dados/dados_locais_nativos.dart' as plataforma;
import 'dados/senha_local.dart';
import 'pages/documentos_page.dart';
import 'pages/formulario_cidadao_page.dart';
import 'pages/perfil_page.dart';
import 'pages/solicitacoes_page.dart';

void main() => runApp(criarApp());

Widget criarApp({
  DadosLocais? dados,
  SenhaLocal senhaLocal = const SenhaLocal(),
}) {
  return RepositoryProvider<DadosLocais>(
    create: (_) => dados ?? plataforma.criarDadosLocais(),
    dispose: (dados) => unawaited(dados.close()),
    child: MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => DocumentoCubit(
            repositorio: context.read<DadosLocais>().documentos,
          ),
        ),
        BlocProvider(
          create: (context) => AgendamentoCubit(context.read<DadosLocais>().agendamentos),
        ),
        BlocProvider(
          create: (context) => SolicitacaoCubit(
            context.read<DocumentoCubit>(),
            context.read<AgendamentoCubit>(),
            context.read<DadosLocais>().solicitacoes,
          ),
        ),
        BlocProvider(
          create: (context) => CidadaoCubit(
            context.read<DadosLocais>().contas,
            senhaLocal,
          ),
        ),
      ],
      child: const CartorIA(),
    ),
  );
}

class CartorIA extends StatelessWidget {
  const CartorIA({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CartorIA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF174A70),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFDCE3EA)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFDCE3EA)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: Color(0xFF174A70),
              width: 2,
            ),
          ),
        ),
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool mostrarSenha = false;
  bool _entrando = false;

  final emailController = TextEditingController();
  final senhaController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    senhaController.dispose();
    super.dispose();
  }


  Future<void> acessar() async {
    if (_entrando) return;

    final email = emailController.text.trim();
    final senha = senhaController.text;
    final mensagens = ScaffoldMessenger.of(context);
    mensagens.removeCurrentSnackBar();

    if (email.isEmpty || senha.isEmpty) {
      mensagens.showSnackBar(
        const SnackBar(
          content: Text('Preencha o e-mail e a senha.'),
        ),
      );
      return;
    }

    setState(() => _entrando = true);
    try {
      final cidadao = await context.read<CidadaoCubit>().entrar(email, senha);
      if (!mounted) return;
      if (cidadao == null) {
        mensagens.showSnackBar(
          const SnackBar(content: Text('E-mail ou senha incorretos.')),
        );
        return;
      }

      await context.read<DocumentoCubit>().carregar(cidadao.id);
      if (!mounted) return;
      await context.read<SolicitacaoCubit>().selecionarCidadao(cidadao.id);
      if (!mounted) return;
      // O repositório fica acima da navegação e mantém a tentativa de reconexão.
      if (context.mounted) {
        final pedidos = context.read<SolicitacaoCubit>();
        context.read<DadosLocais?>()?.sincronizador?.iniciar(pedidos.aplicarStatusRemotos);
      }
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    } on Exception {
      if (mounted) {
        context.read<CidadaoCubit>().sair();
        context.read<DocumentoCubit>().limparSessao();
        unawaited(context.read<SolicitacaoCubit>().selecionarCidadao(null));
        mensagens.showSnackBar(
          const SnackBar(content: Text('Não foi possível acessar sua conta.')),
        );
      }
    } finally {
      if (mounted) setState(() => _entrando = false);
    }
  }

  Future<void> abrirCadastro() async {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    final email = await Navigator.of(context).push(
      MaterialPageRoute<String>(builder: (_) => const FormularioCidadaoPage()),
    );
    if (!mounted || email == null) return;

    emailController.text = email;
    senhaController.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Conta criada. Entre com sua senha.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 430),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 35),

                  // Identidade visual
                  const Icon(
                    Icons.account_balance_outlined,
                    size: 76,
                    color: Color(0xFF174A70),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    'CartorIA',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF174A70),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Serviços de cartório mais simples e acessíveis.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: Color(0xFF64748B),
                    ),
                  ),

                  const SizedBox(height: 48),

                  const Text(
                    'Bem-vindo!',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Entre na sua conta para continuar.',
                    style: TextStyle(
                      fontSize: 15,
                      color: Color(0xFF64748B),
                    ),
                  ),

                  const SizedBox(height: 28),

                  const Text(
                    'E-mail',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 8),

                  TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      hintText: 'seuemail@exemplo.com',
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Senha',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 8),

                  TextField(
                    controller: senhaController,
                    obscureText: !mostrarSenha,
                    decoration: InputDecoration(
                      hintText: 'Digite sua senha',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        icon: Icon(
                          mostrarSenha
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          setState(() {
                            mostrarSenha = !mostrarSenha;
                          });
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    height: 54,
                    child: ElevatedButton(
                      onPressed: _entrando ? null : acessar,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF174A70),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        _entrando ? 'Entrando…' : 'Entrar',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 22),

                  Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      const Text('Ainda não possui uma conta?'),
                      TextButton(
                        onPressed: _entrando ? null : abrirCadastro,
                        child: const Text('Cadastre-se'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 35),

                  const Text(
                    'CartorIA © 2026',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int paginaSelecionada = 0;

  final List<String> titulos = [
    'Início',
    'Solicitações',
    'Documentos',
    'Perfil',
  ];

  @override
  Widget build(BuildContext context) {
    final paginas = [
      construirInicio(),
      const SolicitacoesPage(),
      const DocumentosPage(),
      PerfilPage(aoSair: sair),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'CartorIA',
          style: const TextStyle(
            color: Color(0xFF174A70),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Notificações em desenvolvimento.'),
                ),
              );
            },
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),

      body: paginas[paginaSelecionada],

      bottomNavigationBar: NavigationBar(
        selectedIndex: paginaSelecionada,
        onDestinationSelected: (index) {
          setState(() {
            paginaSelecionada = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Início',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            label: 'Pedidos',
          ),
          NavigationDestination(
            icon: Icon(Icons.folder_outlined),
            label: 'Documentos',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }

  Widget construirInicio() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),

          const Text(
            'Olá, seja bem-vindo!',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Color(0xFF174A70),
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Como podemos ajudar você hoje?',
            style: TextStyle(
              fontSize: 15,
              color: Color(0xFF64748B),
            ),
          ),

          const SizedBox(height: 30),

          const Text(
            'Serviços disponíveis',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          servicoCard(
            'Solicitar certidão',
            'Nascimento, casamento ou óbito',
            Icons.description_outlined,
            tiposPermitidos: SolicitacoesPage.tiposCertidao,
          ),

          servicoCard(
            SolicitacoesPage.procuracao,
            'Prepare sua solicitação',
            Icons.article_outlined,
            tiposPermitidos: const [SolicitacoesPage.procuracao],
          ),

          servicoCard(
            SolicitacoesPage.reconhecimentoDeFirma,
            'Prepare sua solicitação',
            Icons.edit_document,
            tiposPermitidos: const [SolicitacoesPage.reconhecimentoDeFirma],
          ),

          const SizedBox(height: 24),

          const Text(
            'Acompanhe seus pedidos',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Card(
            color: Colors.white,
            elevation: 0,
            child: ListTile(
              leading: const Icon(
                Icons.assignment_outlined,
                color: Color(0xFF174A70),
                size: 32,
              ),
              title: const Text('Minhas solicitações'),
              subtitle: const Text(
                'Consulte o andamento dos seus pedidos',
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                setState(() {
                  paginaSelecionada = 1;
                });
              },
            ),
          ),

          const SizedBox(height: 24),

          Card(
            color: const Color(0xFFE7F0F7),
            elevation: 0,
            child: ListTile(
              leading: const Icon(
                Icons.smart_toy_outlined,
                color: Color(0xFF174A70),
                size: 38,
              ),
              title: const Text(
                'Precisa de ajuda?',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text(
                'Converse com nosso assistente inteligente.',
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Assistente em desenvolvimento.'),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget servicoCard(
    String titulo,
    String descricao,
    IconData icone, {
    required List<String> tiposPermitidos,
  }) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFE7F0F7),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icone,
            color: const Color(0xFF174A70),
            size: 28,
          ),
        ),
        title: Text(
          titulo,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(descricao),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () async {
          final salvou = await SolicitacoesPage.abrirFormulario(
            context,
            tiposPermitidos: tiposPermitidos,
          );
          if (salvou == true && mounted) {
            setState(() {
              paginaSelecionada = 1;
            });
          }
        },
      ),
    );
  }

  void sair() {
    context.read<CidadaoCubit>().sair();
    context.read<DocumentoCubit>().limparSessao();
    unawaited(context.read<SolicitacaoCubit>().selecionarCidadao(null));
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const LoginPage()),
    );
  }
}
