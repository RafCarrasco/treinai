import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../design/theme.dart';              // já existe
import '../../design/tokens/colors.dart';      // já existe
import '../../ui/atoms/app_button.dart';       // nosso botão com gradiente

enum AuthTab { login, signup }

class AuthPage extends StatefulWidget {
  final AuthTab initialTab;
  const AuthPage({super.key, this.initialTab = AuthTab.login});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> with TickerProviderStateMixin {
  
  late final TabController _tabs = TabController(
    length: 2,
    vsync: this,
    initialIndex: widget.initialTab == AuthTab.signup ? 1 : 0,
  );
      
  // login
  final _loginEmail = TextEditingController();
  final _loginPass  = TextEditingController();

  // signup
  final _name   = TextEditingController();
  final _email  = TextEditingController();
  final _pass   = TextEditingController();
  String _role  = 'athlete'; // athlete | trainer

  bool _loading = false;



  @override
  void dispose() {
    _tabs.dispose();
    _loginEmail.dispose();
    _loginPass.dispose();
    _name.dispose();
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    setState(() => _loading = true);
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _loginEmail.text.trim(),
        password: _loginPass.text.trim(),
      );
      if (mounted) context.go('/'); // ajuste se sua home é /dashboard
    } on FirebaseAuthException catch (e) {
      _showError(e.message ?? 'Erro ao entrar');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _handleSignup() async {
    setState(() => _loading = true);
    try {
      final cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _email.text.trim(),
        password: _pass.text.trim(),
      );

      // salva perfil básico
      final uid = cred.user!.uid;
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'name': _name.text.trim(),
        'email': _email.text.trim(),
        'role': _role,                // athlete | trainer
        'createdAt': FieldValue.serverTimestamp(),
      });

      // atualiza displayName (opcional)
      await cred.user!.updateDisplayName(_name.text.trim());

      if (mounted) context.go('/');
    } on FirebaseAuthException catch (e) {
      _showError(e.message ?? 'Erro ao criar conta');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: isDark ? AppColors.bgDark : AppColors.bgLight,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo + título (halter + Treinaí)
                  GestureDetector(
                    onTap: () => context.go('/'),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.fitness_center_rounded,
                            size: 32, color: AppColors.primary),
                        SizedBox(width: 10),
                        Text('Treinaí',
                          style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.w800)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // CARD com blur (glass)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.r2xl),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        decoration: BoxDecoration(
                          color: (isDark
                                  ? AppColors.surfaceDark
                                  : AppColors.surfaceLight)
                              .withOpacity(0.7),
                          borderRadius: BorderRadius.circular(AppRadius.r2xl),
                          border: Border.all(
                            color: (isDark
                                    ? AppColors.borderDark
                                    : AppColors.borderLight)
                                .withOpacity(0.5),
                          ),
                        ),
                        padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('Bem-vindo',
                                style: TextStyle(
                                  fontSize: 22, fontWeight: FontWeight.w800)),
                            const SizedBox(height: 6),
                            Text(
                              'Entre ou crie sua conta para começar',
                              style: Theme.of(context).textTheme.bodySmall,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),

                            // Segmented Tabs (Entrar / Criar Conta)
                            _SegmentedTabs(controller: _tabs),

                            const SizedBox(height: 16),
                            SizedBox(
                              height: 340, // deixa altura estável ao trocar de aba
                              child: TabBarView(
                                controller: _tabs,
                                physics: const BouncingScrollPhysics(),
                                children: [
                                  // LOGIN
                                  _AuthForm(
                                    children: [
                                      _LabeledTextField(
                                        label: 'Email',
                                        controller: _loginEmail,
                                        keyboardType: TextInputType.emailAddress,
                                      ),
                                      _LabeledTextField(
                                        label: 'Senha',
                                        controller: _loginPass,
                                        obscure: true,
                                      ),
                                      const SizedBox(height: 8),
                                      AppButton(
                                        label: _loading ? 'Entrando...' : 'Entrar',
                                        onPressed: _loading ? null : _handleLogin,
                                        variant: AppButtonVariant.primary,
                                      ),
                                    ],
                                  ),

                                  // SIGNUP
                                  _AuthForm(
                                    children: [
                                      _LabeledTextField(
                                        label: 'Nome Completo',
                                        controller: _name,
                                      ),
                                      _LabeledTextField(
                                        label: 'Email',
                                        controller: _email,
                                        keyboardType: TextInputType.emailAddress,
                                      ),
                                      _LabeledTextField(
                                        label: 'Senha',
                                        controller: _pass,
                                        obscure: true,
                                      ),
                                      _LabeledDropdown(
                                        label: 'Tipo de Conta',
                                        value: _role,
                                        items: const [
                                          DropdownMenuItem(
                                            value: 'athlete',
                                            child: Text('Atleta'),
                                          ),
                                          DropdownMenuItem(
                                            value: 'trainer',
                                            child: Text('Treinador'),
                                          ),
                                        ],
                                        onChanged: (v) =>
                                            setState(() => _role = v ?? 'athlete'),
                                      ),
                                      const SizedBox(height: 8),
                                      AppButton(
                                        label: _loading
                                            ? 'Criando conta...'
                                            : 'Criar Conta',
                                        onPressed: _loading ? null : _handleSignup,
                                        variant: AppButtonVariant.primary,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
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

/// Segmented control estilo Tabs do Lovable
class _SegmentedTabs extends StatelessWidget {
  final TabController controller;
  const _SegmentedTabs({required this.controller});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final border = (isDark ? AppColors.borderDark : AppColors.borderLight);

    return Container(
      height: 44,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: border.withOpacity(.6)),
        color: (isDark ? AppColors.accentDark : AppColors.accentLight)
            .withOpacity(.5),
      ),
      child: TabBar(
        controller: controller,
        indicatorSize: TabBarIndicatorSize.tab,
        labelPadding: EdgeInsets.zero,
        indicator: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primary, AppColors.secondary],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(999),
        ),
        labelColor: Colors.white,
        unselectedLabelColor:
            (isDark ? AppColors.mutedDark : AppColors.mutedLight),
        tabs: const [
          Tab(text: 'Entrar'),
          Tab(text: 'Criar Conta'),
        ],
      ),
    );
  }
}

/// Wrapper com espaçamento entre campos
class _AuthForm extends StatelessWidget {
  final List<Widget> children;
  const _AuthForm({required this.children});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      itemBuilder: (_, i) => children[i],
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemCount: children.length,
    );
  }
}

/// Campo com Label acima (igual shadcn)
class _LabeledTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final bool obscure;

  const _LabeledTextField({
    required this.label,
    required this.controller,
    this.keyboardType,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(color: isDark ? AppColors.mutedDark : AppColors.mutedLight)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscure,
          decoration: InputDecoration(
            hintText: label == 'Senha' ? '••••••••' : null,
            filled: true,
            fillColor: (isDark ? AppColors.bgDark : AppColors.bgLight),
          ),
        ),
      ],
    );
  }
}

/// Dropdown com label (para tipo de conta)
class _LabeledDropdown extends StatelessWidget {
  final String label;
  final String value;
  final List<DropdownMenuItem<String>> items;
  final ValueChanged<String?> onChanged;

  const _LabeledDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(color: isDark ? AppColors.mutedDark : AppColors.mutedLight)),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          value: value,
          items: items,
          onChanged: onChanged,
          decoration: const InputDecoration(),
        ),
      ],
    );
  }
}
