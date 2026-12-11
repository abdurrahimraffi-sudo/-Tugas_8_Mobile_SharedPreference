import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Menyimpan nama pengguna di SharedPreferences.
class UserService {
  UserService._();

  static const String _keyNama = 'nama_pengguna';

  /// String kosong berarti belum ada nama.
  static final ValueNotifier<String> nama = ValueNotifier<String>('');

  /// Dipanggil sekali saat aplikasi dimulai.
  static Future<void> muat() async {
    final prefs = await SharedPreferences.getInstance();
    nama.value = prefs.getString(_keyNama) ?? '';
  }

  static Future<void> simpan(String namaBaru) async {
    final prefs = await SharedPreferences.getInstance();
    final bersih = namaBaru.trim();
    await prefs.setString(_keyNama, bersih);
    nama.value = bersih;
  }
}
