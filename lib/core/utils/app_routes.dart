import 'package:flutter/material.dart';

import '../../presentation/login/login_page.dart';
import '../../presentation/users/users_page.dart';
import '../../presentation/video_call/video_call_page.dart';

class AppRoutes {
  static const String login = '/login';
  static const String users = '/users';
  static const String videoCall = '/video-call';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case users:
        return MaterialPageRoute(builder: (_) => const UsersPage());
      case videoCall:
        final args = settings.arguments as Map<String, dynamic>? ?? {};
        return MaterialPageRoute(
          builder: (_) => VideoCallPage(
            userName: args['userName'] as String? ?? 'Guest',
          ),
        );
      default:
        return MaterialPageRoute(builder: (_) => const LoginPage());
    }
  }
}


