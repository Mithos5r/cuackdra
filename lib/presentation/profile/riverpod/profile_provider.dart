import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/app_repository.dart';
import '../../../domain/profile_domain.dart';

/// Estado de sesión sincronizado con la capa de datos. En modo real lo
/// mantiene el bootstrap de `main.dart` escuchando al session manager; en
/// modo mock lo controlan las acciones [signInAsGuest] y [signOut].
final isAuthenticatedProvider = StateProvider<bool>((ref) {
  return ref.read(appRepositoryProvider).isAuthenticated;
});

/// Inicia sesión en modo demo (solo mock).
Future<void> signInAsGuest(WidgetRef ref) async {
  await ref.read(appRepositoryProvider).signInAsGuest();
  ref.read(isAuthenticatedProvider.notifier).state = true;
}

/// Inicia sesión con Google (mock o servidor real).
Future<void> signInWithGoogle(WidgetRef ref) async {
  await ref.read(appRepositoryProvider).signInWithGoogle();
}

/// Cierra la sesión activa (mock o servidor).
Future<void> signOut(WidgetRef ref) async {
  await ref.read(appRepositoryProvider).signOut();
  ref.read(isAuthenticatedProvider.notifier).state = false;
}

final profileContentProvider = FutureProvider<ProfileContentDomain>((ref) async {
  ref.watch(isAuthenticatedProvider);
  return ref.watch(appRepositoryProvider).getProfile();
});