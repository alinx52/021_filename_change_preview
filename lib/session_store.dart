import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Keeps the user's last inputs on this device so the next launch resumes
/// where they left off. Values must be JSON-encodable (strings, numbers,
/// booleans, null, and lists or maps of them). Nothing leaves the device.
///
/// Save after each committed change (a selection, a calculation, a list
/// edit), restore once in initState, and clear when the user resets.
class AppSessionStore {
  AppSessionStore._();

  static const _sessionKey = 'app.session.v1';

  static Future<Map<String, Object?>?> load() async {
    try {
      final raw = await SharedPreferencesAsync().getString(_sessionKey);
      if (raw == null) {
        return null;
      }
      final decoded = jsonDecode(raw);
      return decoded is Map<String, Object?> ? decoded : null;
    } catch (_) {
      return null;
    }
  }

  static Future<void> save(Map<String, Object?> values) async {
    try {
      await SharedPreferencesAsync().setString(_sessionKey, jsonEncode(values));
    } catch (_) {}
  }

  static Future<void> clear() async {
    try {
      await SharedPreferencesAsync().remove(_sessionKey);
    } catch (_) {}
  }
}
