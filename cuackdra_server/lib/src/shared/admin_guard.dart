import 'dart:io';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';

import '../generated/protocol.dart';

/// Devuelve los emails admin (por su [Session]) leídos de la password
/// `adminEmails` (o la variable de entorno `CUACK_ADMIN_EMAILS`, CSV).
List<String> adminEmails(Session session) {
  final raw = session.serverpod.getPassword('adminEmails') ??
      Platform.environment['CUACK_ADMIN_EMAILS'];
  if (raw == null || raw.trim().isEmpty) return const [];
  return raw
      .split(',')
      .map((e) => e.trim().toLowerCase())
      .where((e) => e.isNotEmpty)
      .toSet()
      .toList();
}

/// Requiere sesión iniciada y perfil cuyo email esté en la allowlist de
/// [adminEmails]. Lanza [CuackServerException] en caso contrario.
Future<void> requireAdmin(Session session) async {
  if (!session.isUserSignedIn) {
    throw CuackServerException(code: 'authRequired');
  }
  final authUserId = session.authenticated!.authUserId;
  final profile = await AuthServices.instance.userProfiles
      .maybeFindUserProfileByUserId(session, authUserId);
  final allowlist = adminEmails(session);
  if (allowlist.isEmpty) {
    throw CuackServerException(code: 'adminNotConfigured');
  }
  final email = profile?.email?.toLowerCase();
  if (email == null || !allowlist.contains(email)) {
    throw CuackServerException(code: 'notAdmin');
  }
}
