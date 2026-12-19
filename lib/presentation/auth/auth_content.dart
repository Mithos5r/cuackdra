import 'package:cuackdra_ecommerce/core/router/app_router.dart';
import 'package:cuackdra_ecommerce/l10n/app_localizations.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/cuackdra/screen_app_bar.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/password_strength_meter.dart'
    show PasswordRequirement;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'riverpod/auth_provider.dart';
import 'riverpod/verify_code_provider.dart';
import 'section/widgets/login_tab.dart';
import 'section/widgets/register_tab.dart';

class AuthContent extends ConsumerStatefulWidget {
  const AuthContent({super.key, this.initialMode = AuthMode.login});

  final AuthMode initialMode;

  @override
  ConsumerState<AuthContent> createState() => _AuthContentState();
}

class _AuthContentState extends ConsumerState<AuthContent>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;

  // ── login fields ──────────────────────────────────────────────────
  final _loginEmailCtrl = TextEditingController();
  final _loginPassCtrl = TextEditingController();
  bool _loginObscure = true;

  // ── register fields ───────────────────────────────────────────────
  final _regNameCtrl = TextEditingController();
  final _regEmailCtrl = TextEditingController();
  final _regPassCtrl = TextEditingController();
  final _regConfirmCtrl = TextEditingController();
  bool _regObscure = true;
  bool _regConfirmObscure = true;

  @override
  void initState() {
    super.initState();
    final pending = ref.read(pendingRegistrationProvider);
    if (pending != null) {
      _regNameCtrl.text = pending.name;
      _regEmailCtrl.text = pending.email;
    }
    _tabCtrl = TabController(
      length: 2,
      vsync: this,
      initialIndex: widget.initialMode == AuthMode.register ? 1 : 0,
    );
    _tabCtrl.addListener(() => ref.read(authProvider.notifier).clearErrors());
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    _loginEmailCtrl.dispose();
    _loginPassCtrl.dispose();
    _regNameCtrl.dispose();
    _regEmailCtrl.dispose();
    _regPassCtrl.dispose();
    _regConfirmCtrl.dispose();
    super.dispose();
  }

  // ── helpers ────────────────────────────────────────────────────────
  bool get _loginReady =>
      _loginEmailCtrl.text.trim().isNotEmpty && _loginPassCtrl.text.isNotEmpty;

  bool get _regHasUpper => _regPassCtrl.text.contains(RegExp(r'[A-Z]'));
  bool get _regHasDigitOrSymbol =>
      _regPassCtrl.text.contains(RegExp(r'[\d\W_]'));
  bool get _regPassesLocal =>
      _regPassCtrl.text.length >= 8 && _regHasUpper && _regHasDigitOrSymbol;
  bool get _regRepeatMatch =>
      _regConfirmCtrl.text.isNotEmpty &&
      _regConfirmCtrl.text == _regPassCtrl.text;
  bool get _regReady =>
      _regNameCtrl.text.trim().length >= 3 &&
      _regEmailCtrl.text.trim().isNotEmpty &&
      _regPassesLocal &&
      _regRepeatMatch;

  List<PasswordRequirement> get _registerRequirements {
    final l = AppLocalizations.of(context);
    return [
      PasswordRequirement(label: l.reqMinLength, isMet: (p) => p.length >= 8),
      PasswordRequirement(
        label: l.reqUppercase,
        isMet: (p) => RegExp(r'[A-Z]').hasMatch(p),
      ),
      PasswordRequirement(
        label: l.reqNumberSymbol,
        isMet: (p) => RegExp(r'[\d\W_]').hasMatch(p),
      ),
      PasswordRequirement(
        label: l.reqSecureNest,
        isMet: (p) =>
            p.length >= 8 &&
            RegExp(r'[A-Z]').hasMatch(p) &&
            RegExp(r'[\d\W_]').hasMatch(p),
      ),
    ];
  }

  // ── submit handlers ───────────────────────────────────────────────
  Future<void> _submitLogin() async {
    if (ref.read(authProvider).loading) return;
    final l = AppLocalizations.of(context);
    if (!_loginReady) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l.errCheckFields)));
      return;
    }
    final ok = await ref
        .read(authProvider.notifier)
        .login(_loginEmailCtrl.text.trim(), _loginPassCtrl.text);
    if (ok && mounted) {
      // Cierra el grupo de Autofill con guardado para que el sistema ofrezca
      // guardar o actualizar estas credenciales. Solo en éxito: con un login
      // fallido el gestor acabaría guardando una contraseña incorrecta.
      TextInput.finishAutofillContext();
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l.welcomeBackToast)));
      context.go(AppRoutes.home);
    }
  }

  Future<void> _submitRegister() async {
    if (ref.read(authProvider).loading) return;
    final l = AppLocalizations.of(context);
    if (!_regReady) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l.errCheckFields)));
      return;
    }
    final token = await ref
        .read(authProvider.notifier)
        .register(
          email: _regEmailCtrl.text.trim(),
          password: _regPassCtrl.text,
          name: _regNameCtrl.text.trim(),
        );
    if (token != null && mounted) {
      ref
          .read(pendingRegistrationProvider.notifier)
          .state = PendingRegistration(
        email: _regEmailCtrl.text.trim(),
        name: _regNameCtrl.text.trim(),
        registerToken: token,
      );
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l.accountCreatedToast)));
      context.go(
        '${AppRoutes.verifyCode}?email=${Uri.encodeComponent(_regEmailCtrl.text.trim())}',
      );
    }
  }

  String _errorMessage(AppLocalizations l, String? code) {
    switch (code) {
      case 'invalid':
        return l.loginInvalid;
      case 'network':
        return l.errNetwork;
      case 'tooManyAttempts':
        return l.errTooManyAttempts;
      case 'emailInUse':
        return l.errEmailInUse;
      case 'policyViolation':
        return l.errPasswordPolicy;
      case 'invalidCode':
        return l.errCheckFields;
      case 'unauthorized':
        return l.loginRequired;
      case 'error':
        return l.errValidation;
      default:
        return l.errServer;
    }
  }

  Future<void> _submitGuest() async {
    if (ref.read(authProvider).loading) return;
    final ok = await ref.read(authProvider.notifier).signInAsGuest();
    if (ok && mounted) context.go(AppRoutes.home);
  }

  Future<void> _submitGoogle() async {
    if (ref.read(authProvider).loading) return;
    final ok = await ref.read(authProvider.notifier).signInWithGoogle();
    if (ok && mounted) context.go(AppRoutes.home);
  }

  // ── build ──────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final state = ref.watch(authProvider);

    ref.listen<AuthState>(authProvider, (prev, cur) {
      if (!mounted) return;
      final error = cur.loginError ?? cur.registerError;
      if (error != null) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(_errorMessage(l, error))));
        ref.read(authProvider.notifier).clearErrors();
      }
    });

    return Scaffold(
      appBar: CuackdraAppBar(title: l.clubCuackdra, subtitle: l.authTagline),
      body: AutofillGroup(
        // Grupo único para los dos tabs: el enrutado de los hints
        // (`password`/`username` en login, `newPassword`/`newUsername` en
        // registro) evita que el gestor rellene el tab equivocado.
        //
        // `cancel` al destruirse: el cierre con guardado se hace a mano solo
        // en los submits correctos, para no ofrecer guardar una contraseña
        // equivocada si el usuario login fallido y luego navega fuera.
        onDisposeAction: AutofillContextAction.cancel,
        child: Column(
          children: [
            // ── tab bar ───────────────────────────────────────────────
            Container(
              margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              decoration: BoxDecoration(
                color: cs.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(30),
              ),
              child: TabBar(
                controller: _tabCtrl,
                indicator: BoxDecoration(
                  color: cs.primaryContainer,
                  borderRadius: BorderRadius.circular(30),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: cs.onPrimaryContainer,
                unselectedLabelColor: cs.onSurfaceVariant,
                labelStyle: tt.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: tt.titleSmall,
                dividerColor: Colors.transparent,
                tabs: [
                  Tab(text: l.authTabLogin),
                  Tab(text: l.authTabRegister),
                ],
              ),
            ),

            // ── tab body ──────────────────────────────────────────────
            Expanded(
              child: TabBarView(
                controller: _tabCtrl,
                children: [
                  LoginTab(
                    emailCtrl: _loginEmailCtrl,
                    passCtrl: _loginPassCtrl,
                    obscure: _loginObscure,
                    onObscure: () =>
                        setState(() => _loginObscure = !_loginObscure),
                    isReady: () => _loginReady,
                    loading: state.loading,
                    onSubmit: _submitLogin,
                    onGuest: _submitGuest,
                    onGoogle: _submitGoogle,
                  ),
                  RegisterTab(
                    nameCtrl: _regNameCtrl,
                    emailCtrl: _regEmailCtrl,
                    passCtrl: _regPassCtrl,
                    confirmCtrl: _regConfirmCtrl,
                    obscurePass: _regObscure,
                    obscureConfirm: _regConfirmObscure,
                    onObscurePass: () =>
                        setState(() => _regObscure = !_regObscure),
                    onObscureConfirm: () => setState(
                      () => _regConfirmObscure = !_regConfirmObscure,
                    ),
                    requirements: _registerRequirements,
                    isRepeatReady: () => _regRepeatMatch,
                    isReady: () => _regReady,
                    loading: state.loading,
                    onSubmit: _submitRegister,
                    onGuest: _submitGuest,
                    onGoogle: _submitGoogle,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
