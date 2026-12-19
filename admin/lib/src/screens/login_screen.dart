import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart'
    hide UserProfile;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    show EmailAccountLoginException;

import '../util/errors.dart';

class _AdminAccessDenied implements Exception {
  const _AdminAccessDenied();
}

/// Formulario de acceso a la consola admin. Solo email/password (auth del
/// server); tras autenticar se verifica que la cuenta esté en la allowlist de
/// staff antes de dejar entrar.
class LoginScreen extends StatefulWidget {
  final cuackdra.Client client;

  const LoginScreen({super.key, required this.client});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _submitting = false;
  String? _error;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final authSuccess = await widget.client.cuackAuth.login(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
      await widget.client.auth.updateSignedInUser(authSuccess);
      await _verifyAdminAccess();
      if (!mounted) return;
      // Credenciales confirmadas: se cierra el grupo de Autofill con guardado
      // para que el sistema ofrezca recordarlas.
      TextInput.finishAutofillContext();
      // Una vez autenticada, _AuthGate (ValueListenableBuilder) navega a la
      // consola de forma reactiva.
    } on _AdminAccessDenied {
      // _verifyAdminAccess ya dejó el mensaje en _error y cerró la sesión.
    } on EmailAccountLoginException catch (e) {
      if (!mounted) return;
      setState(() {
        _error = adminErrorMessage(e);
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = adminErrorMessage(e);
      });
    } finally {
      if (mounted) {
        setState(() {
          _submitting = false;
        });
      }
    }
  }

  /// Comprueba que la cuenta recién autenticada está en la allowlist de staff
  /// con una llamada que solo el admin puede hacer. Si no lo está, cierra la
  /// sesión para no dejar entrar a un usuario normal en la consola.
  Future<void> _verifyAdminAccess() async {
    try {
      await widget.client.staff.listCategories();
    } catch (e) {
      final isDenial = _isAdminDenial(e);
      // En errores transitorios (red/500) no confundimos con "sin permisos":
      // cerramos la sesión local para que el gate no entre a la consola con la
      // verificación pendiente, pero mostramos un mensaje honesto y reintentable.
      try {
        await widget.client.auth.signOutDevice();
      } catch (_) {
        // `signOutDevice` limpia la sesión local en `finally`; si además falla
        // la llamada al server no debe tapar el mensaje real del error.
      }
      if (mounted) {
        setState(() {
          _error = isDenial
              ? adminErrorMessage(e)
              : 'No se pudo verificar el acceso de administrador. '
                    '${adminErrorMessage(e)}';
        });
      }
      throw const _AdminAccessDenied();
    }
  }

  bool _isAdminDenial(Object error) {
    if (error is cuackdra.CuackServerException) {
      return error.code == 'notAdmin' ||
          error.code == 'adminNotConfigured' ||
          error.code == 'authRequired';
    }
    if (error is cuackdra.ServerpodClientHttpException) {
      final status = error.statusCode;
      return status == 401 || status == 403;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: AutofillGroup(
              // Si el login falla no se deben guardar esas credenciales.
              onDisposeAction: AutofillContextAction.cancel,
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(
                      Icons.egg_alt,
                      size: 72,
                      color: Color(0xFFD4AF37),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Cuackdra Admin',
                      textAlign: TextAlign.center,
                      style: textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Gestión de patitos y pedidos',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 32),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      autocorrect: false,
                      autofillHints: const [AutofillHints.username],
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        hintText: 'admin@cuackdra.es',
                        prefixIcon: Icon(Icons.mail_outline),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Introduce tu email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      autofillHints: const [AutofillHints.password],
                      textInputAction: TextInputAction.done,
                      decoration: const InputDecoration(
                        labelText: 'Contraseña',
                        prefixIcon: Icon(Icons.lock_outline),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Introduce tu contraseña';
                        }
                        return null;
                      },
                      onFieldSubmitted: (_) {
                        if (!_submitting) _submit();
                      },
                    ),
                    if (_error != null) ...[
                      const SizedBox(height: 16),
                      Text(
                        _error!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: _submitting ? null : _submit,
                      child: _submitting
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Entrar'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
