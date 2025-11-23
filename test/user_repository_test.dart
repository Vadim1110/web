import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:main/repositories/user_repository.dart';
import 'package:main/models/user_model.dart';

void main() {
  group('UserRepository tests', () {
    late UserRepository repository;

    setUp(() async {
      // Ініціалізуємо "чисті" SharedPreferences для кожного тесту
      SharedPreferences.setMockInitialValues({});
      repository = UserRepository();
      await repository.loadUsers();
    });

    test('Initial user list contains default Vadym', () async {
      expect(repository.users.isNotEmpty, true);
      expect(repository.users.first.name, contains('Вадим'));
    });

    test('Add new user', () async {
      final user = UserModel(
        name: 'Новий користувач',
        age: 25,
        education: 'КНУ',
        hobby: 'Читання',
        email: 'new@example.com',
        phone: '0987654321',
      );

      await repository.addUser(user);

      expect(repository.users.length, greaterThan(1));
      expect(repository.users.last.name, 'Новий користувач');
    });

    test('Duplicate user', () async {
      final user = repository.users.first;

      await repository.duplicateUser(user);

      expect(repository.users.length, greaterThan(1));
      expect(repository.users.last.name, contains('(копія)'));
    });
  });
}
