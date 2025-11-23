import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app/app_router.dart';
import 'viewmodels/theme_viewmodel.dart';
import 'viewmodels/user_list_viewmodel.dart';
import 'viewmodels/resume_viewmodel.dart';
import 'viewmodels/github_viewmodel.dart';

Future<void> main() async {
  // Ініціалізація Flutter перед асинхронними викликами
  WidgetsFlutterBinding.ensureInitialized();

  // Створюємо і ініціалізуємо UserListViewModel
  final userListViewModel = UserListViewModel();
  await userListViewModel
      .init(); // 👈 Завантажує користувачів із SharedPreferences

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeViewModel()),
        ChangeNotifierProvider(
            create: (_) =>
                userListViewModel), // 👈 передаємо вже ініціалізований
        ChangeNotifierProvider(create: (_) => ResumeViewModel()),
        ChangeNotifierProvider(create: (_) => GithubViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeViewModel = context.watch<ThemeViewModel>();

    return MaterialApp.router(
      title: 'Resume Builder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: themeViewModel.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      routerConfig: AppRouter.router,
    );
  }
}
