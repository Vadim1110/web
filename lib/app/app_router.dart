import 'package:go_router/go_router.dart';
import '../views/home_page.dart';
import '../views/about_page.dart';
import '../views/add_resume_page.dart';
import '../models/user_model.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/about',
        builder: (context, state) => const AboutPage(),
      ),
      GoRoute(
        path: '/add',
        builder: (context, state) {
          final user = state.extra as UserModel?;
          return AddResumePage(baseUser: user);
        },
      ),
    ],
  );
}
