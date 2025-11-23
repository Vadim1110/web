import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class LocalStorageService {
  static const String _key = 'saved_resumes';

  Future<void> saveUsers(List<UserModel> users) async {
    final prefs = await SharedPreferences.getInstance();
    final userList = users.map((u) => jsonEncode(u.toJson())).toList();
    await prefs.setStringList(_key, userList);
  }

  Future<List<UserModel>> loadUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final storedData = prefs.getStringList(_key) ?? [];
    return storedData.map((data) {
      final map = jsonDecode(data);
      return UserModel.fromJson(map);
    }).toList();
  }
}
