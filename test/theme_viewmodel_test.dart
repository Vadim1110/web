import 'package:flutter_test/flutter_test.dart';
import 'package:main/viewmodels/theme_viewmodel.dart';

void main() {
  group('ThemeViewModel', () {
    test('should toggle theme correctly', () async {
      final viewModel = ThemeViewModel();

      // Початково тема — світла
      expect(viewModel.isDarkMode, false);

      // Перемикаємо
      await viewModel.toggleTheme();

      // Очікуємо, що тепер темна
      expect(viewModel.isDarkMode, true);
    });
  });
}
