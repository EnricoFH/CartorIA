import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/cidadao_cubit.dart';
import '../models/cidadao.dart';

class FormularioCidadaoPage extends StatefulWidget {
  const FormularioCidadaoPage({super.key, this.cidadao});

  final Cidadao? cidadao;

  @override
  State<FormularioCidadaoPage> createState() => _FormularioCidadaoPageState();
}

class _FormularioCidadaoPageState extends State<FormularioCidadaoPage> {
  final _formulario = GlobalKey<FormState>();
  final _nome = TextEditingController();
  final _cpf = TextEditingController();
  final _telefone = TextEditingController();
  final _email = TextEditingController();
  final _senha = TextEditingController();
  String? _erro;
  bool _salvando = false;

  bool get _editando => widget.cidadao != null;

  @override
  void initState() {
    super.initState();
    final cidadao = widget.cidadao;
    if (cidadao == null) return;
    _nome.text = cidadao.nome;
    _telefone.text = cidadao.telefone;
    _email.text = cidadao.email;
  }

  @override
  void dispose() {
    _nome.dispose();
    _cpf.dispose();
    _telefone.dispose();
    _email.dispose();
    _senha.dispose();
    super.dispose();
  }

  String? _validarObrigatorio(String? valor) {
    return (valor ?? '').trim().isEmpty ? 'Preencha este campo.' : null;
  }

  Future<void> _salvar() async {
    if (_salvando || !_formulario.currentState!.validate()) return;

    final cubit = context.read<CidadaoCubit>();
    final nome = _nome.text.trim();
    final telefone = _telefone.text.trim();
    final email = _email.text.trim();
    setState(() {
      _salvando = true;
      _erro = null;
    });

    String? erro;
    try {
      erro = _editando
          ? await cubit.editarPerfil(
              nome: nome,
              telefone: telefone,
              email: email,
            )
          : await cubit.cadastrar(
              nome: nome,
              cpf: _cpf.text.trim(),
              telefone: telefone,
              email: email,
              senha: _senha.text,
            );
    } on Exception {
      erro = 'Não foi possível salvar os dados da conta.';
    }
    if (!mounted) return;
    setState(() {
      _salvando = false;
      _erro = erro;
    });
    if (erro != null) return;
    Navigator.of(context).pop(email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_editando ? 'Editar perfil' : 'Criar conta')),
      body: Form(
        key: _formulario,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: _nome,
              decoration: const InputDecoration(labelText: 'Nome'),
              textCapitalization: TextCapitalization.words,
              validator: _validarObrigatorio,
            ),
            if (!_editando) ...[
              const SizedBox(height: 16),
              TextFormField(
                controller: _cpf,
                decoration: const InputDecoration(labelText: 'CPF fictício'),
                keyboardType: TextInputType.number,
                validator: (valor) {
                  return RegExp(r'^\d{11}$').hasMatch((valor ?? '').trim())
                      ? null
                      : 'Informe 11 dígitos, sem pontos ou traço.';
                },
              ),
            ],
            const SizedBox(height: 16),
            TextFormField(
              controller: _telefone,
              decoration: const InputDecoration(labelText: 'Telefone'),
              keyboardType: TextInputType.phone,
              validator: _validarObrigatorio,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _email,
              decoration: const InputDecoration(labelText: 'E-mail'),
              keyboardType: TextInputType.emailAddress,
              validator: (valor) {
                return RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$')
                        .hasMatch((valor ?? '').trim())
                    ? null
                    : 'Informe um e-mail válido.';
              },
            ),
            if (!_editando) ...[
              const SizedBox(height: 16),
              TextFormField(
                controller: _senha,
                decoration: const InputDecoration(labelText: 'Senha'),
                obscureText: true,
                validator: _validarObrigatorio,
              ),
            ],
            if (_erro case final erro?) ...[
              const SizedBox(height: 16),
              Text(
                erro,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _salvando ? null : _salvar,
              child: Text(_editando ? 'Salvar alterações' : 'Criar conta'),
            ),
          ],
        ),
      ),
    );
  }
}
