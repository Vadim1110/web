import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class UserRepository {
  static const String _key = 'users_list';
  List<UserModel> _users = [];

  List<UserModel> get users => _users;

  Future<void> loadUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_key);

    if (jsonString != null) {
      final List decoded = jsonDecode(jsonString);
      _users = decoded.map((e) => UserModel.fromJson(e)).toList();
    } else {
      _users = [
        UserModel(
          name: 'Вадим Ананко',
          age: 20,
          education: 'ХПІ, програмна інженерія',
          hobby: 'Футбол',
          email: 'vadim@example.com',
          phone: '+380991234567',
        ),
      ];
      await saveUsers();
    }
  }

  Future<void> saveUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(_users.map((e) => e.toJson()).toList());
    await prefs.setString(_key, jsonString);
  }

  Future<void> addUser(UserModel user) async {
    _users.add(user);
    await saveUsers();
  }

  Future<void> duplicateUser(UserModel user) async {
    final newUser = UserModel(
      name: '${user.name} (копія)',
      age: user.age,
      education: user.education,
      hobby: user.hobby,
      email: user.email,
      phone: user.phone,
    );
    _users.add(newUser);
    await saveUsers();
  }
}
