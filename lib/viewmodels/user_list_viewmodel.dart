import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../repositories/user_repository.dart';

class UserListViewModel extends ChangeNotifier {
  final UserRepository _repository = UserRepository();

  List<UserModel> get users => _repository.users;

  Future<void> init() async {
    await _repository.loadUsers();
    notifyListeners();
  }

  Future<void> addUser(UserModel user) async {
    await _repository.addUser(user);
    notifyListeners();
  }

  Future<void> duplicateUser(UserModel user) async {
    await _repository.duplicateUser(user);
    notifyListeners();
  }
}
