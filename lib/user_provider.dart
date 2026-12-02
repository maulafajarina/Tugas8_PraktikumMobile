import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider extends ChangeNotifier {
  String _nama = '';
  String get nama => _nama;

  static const String _namaKey = 'nama_key';

  // Memuat nama dari SharedPreferences saat aplikasi dibuka
  Future<void> loadNama() async {
    final prefs = await SharedPreferences.getInstance();
    _nama = prefs.getString(_namaKey) ?? '';
    notifyListeners();
  }

  // Menyimpan nama ke SharedPreferences
  Future<void> simpanNama(String nama) async {
    _nama = nama;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_namaKey, nama);
  }

  // Menghapus nama dari SharedPreferences
  Future<void> hapusNama() async {
    _nama = '';
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_namaKey);
  }
}