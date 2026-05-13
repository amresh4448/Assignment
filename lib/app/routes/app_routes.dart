import 'package:assignment/app/features/users/model/user_model.dart';
import 'package:assignment/app/features/users/screens/pages/user_detail_screen.dart';
import 'package:assignment/app/features/users/screens/user_list_main_screen.dart';
import 'package:assignment/app/routes/app_pages.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  static final GoRouter router = GoRouter(
    initialLocation: AppPages.users,
    routes: [
      GoRoute(
        path: AppPages.users,
        builder: (context, state) => const UserListScreen(),
      ),

      GoRoute(
        path: AppPages.userDetails,
        builder: (context, state) {
          final user = state.extra as UserModel;

          return UserDetailScreen(user: user);
        },
      ),
    ],
  );
}
