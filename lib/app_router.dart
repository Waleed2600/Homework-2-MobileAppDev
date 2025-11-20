import 'package:flutter/material.dart';
import '../models/board_model.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/home/boards_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/settings/settings_screen.dart';
import '../screens/chat/chat_screen.dart';

/// App router managing all navigation routes
class AppRouter {
  /// Generate routes based on route name
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      
      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      
      case '/register':
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      
      case '/boards':
        return MaterialPageRoute(builder: (_) => const BoardsScreen());
      
      case '/profile':
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      
      case '/settings':
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      
      case '/chat':
        // Extract board argument
        final board = settings.arguments as BoardModel?;
        if (board == null) {
          return MaterialPageRoute(
            builder: (_) => Scaffold(
              appBar: AppBar(title: const Text('Error')),
              body: const Center(
                child: Text('Board not found'),
              ),
            ),
          );
        }
        return MaterialPageRoute(
          builder: (_) => ChatScreen(board: board),
        );
      
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }

  /// Named route constants for easy reference
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String boards = '/boards';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String chat = '/chat';
}
