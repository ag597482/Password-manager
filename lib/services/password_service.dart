import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/password_entry.dart';

class PasswordService {
  static const String _passwordsKey = 'saved_passwords';

  Future<void> savePassword(PasswordEntry password) async {
    final prefs = await SharedPreferences.getInstance();
    final passwords = await getAllPasswords();
    
    // Check if password with same ID already exists (for updates)
    final existingIndex = passwords.indexWhere((p) => p.id == password.id);
    
    if (existingIndex != -1) {
      passwords[existingIndex] = password;
    } else {
      passwords.add(password);
    }
    
    final passwordsJson = passwords.map((p) => p.toJson()).toList();
    await prefs.setString(_passwordsKey, jsonEncode(passwordsJson));
  }

  Future<List<PasswordEntry>> getAllPasswords() async {
    final prefs = await SharedPreferences.getInstance();
    final passwordsJson = prefs.getString(_passwordsKey);
    
    if (passwordsJson == null) {
      return [];
    }
    
    try {
      final List<dynamic> passwordsList = jsonDecode(passwordsJson);
      return passwordsList
          .map((json) => PasswordEntry.fromJson(json))
          .toList();
    } catch (e) {
      // If there's an error parsing, return empty list
      return [];
    }
  }

  Future<PasswordEntry?> getPasswordById(String id) async {
    final passwords = await getAllPasswords();
    try {
      return passwords.firstWhere((password) => password.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> updatePassword(PasswordEntry password) async {
    await savePassword(password);
  }

  Future<void> deletePassword(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final passwords = await getAllPasswords();
    
    passwords.removeWhere((password) => password.id == id);
    
    final passwordsJson = passwords.map((p) => p.toJson()).toList();
    await prefs.setString(_passwordsKey, jsonEncode(passwordsJson));
  }

  Future<void> clearAllPasswords() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_passwordsKey);
  }

  Future<List<PasswordEntry>> searchPasswords(String query) async {
    final passwords = await getAllPasswords();
    final lowercaseQuery = query.toLowerCase();
    
    return passwords.where((password) {
      return password.entryName.toLowerCase().contains(lowercaseQuery) ||
             password.username.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }
}
