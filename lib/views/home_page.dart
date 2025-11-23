import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/user_list_viewmodel.dart';
import '../viewmodels/resume_viewmodel.dart';
import '../viewmodels/theme_viewmodel.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final users = context.watch<UserListViewModel>().users;
    final themeViewModel = context.watch<ThemeViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Варіанти резюме'),
        actions: [
          IconButton(
            icon: Icon(
                themeViewModel.isDarkMode ? Icons.dark_mode : Icons.light_mode),
            onPressed: () => themeViewModel.toggleTheme(),
          ),
        ],
      ),
      body: users.isEmpty
          ? const Center(child: Text('Немає резюме'))
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(user.name),
                  subtitle: Text(user.education),
                  trailing: IconButton(
                    icon: const Icon(Icons.copy),
                    onPressed: () {
                      context.read<UserListViewModel>().duplicateUser(user);
                    },
                  ),
                  onTap: () {
                    context.read<ResumeViewModel>().setUser(user);
                    context.go('/about');
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/add'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
