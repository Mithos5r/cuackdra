import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

/// Identificador anónimo del dispositivo para el carrito de invitado.
///
/// Se genera una única vez por instalación y se persiste localmente. Mientras
/// no hay sesión, todas las operaciones de carrito viajan con este UUID; al
/// iniciar sesión el servidor migra ese carrito al del usuario.
class GuestCartId {
  GuestCartId._(this.id);

  static const String _prefsKey = 'cuackdra.guestCartId';

  static const Uuid _uuid = Uuid();

  final String id;

  /// Carga el UUID persistido o crea uno nuevo la primera vez.
  static Future<GuestCartId> load() async {
    final prefs = await SharedPreferences.getInstance();
    final existing = prefs.getString(_prefsKey);
    if (existing != null && existing.isNotEmpty) {
      return GuestCartId._(existing);
    }
    final id = _uuid.v4();
    await prefs.setString(_prefsKey, id);
    return GuestCartId._(id);
  }

  /// Genera un UUID nuevo y lo persiste. Se usa al cerrar sesión para que el
  /// carrito anónimo anterior no se migre a la siguiente cuenta autenticada.
  static Future<GuestCartId> reset() async {
    final prefs = await SharedPreferences.getInstance();
    final id = _uuid.v4();
    await prefs.setString(_prefsKey, id);
    return GuestCartId._(id);
  }
}
