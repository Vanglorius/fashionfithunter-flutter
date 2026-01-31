import 'package:flutter/material.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/onboarding/onboarding_screen.dart';
import '../../screens/auth/login_screen.dart';
import '../../screens/auth/register_screen.dart';
import '../../screens/profile/setup_screen.dart';
import '../../screens/profile/profile_view_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/search/search_screen.dart';
import '../../screens/item/item_detail_screen.dart';
import '../../screens/favorites/favorites_screen.dart';
import '../../screens/settings/settings_screen.dart';

class AppRouter {
  // Route names
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String profileSetup = '/profile-setup';
  static const String profileView = '/profile-view';
  static const String home = '/home';
  static const String search = '/search';
  static const String itemDetail = '/item-detail';
  static const String favorites = '/favorites';
  static const String settings = '/settings';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      
      case profileSetup:
        return MaterialPageRoute(builder: (_) => const SetupScreen());
      
      case profileView:
        return MaterialPageRoute(builder: (_) => const ProfileViewScreen());
      
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      
      case search:
        return MaterialPageRoute(builder: (_) => const SearchScreen());
      
      case itemDetail:
        final product = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => ItemDetailScreen(product: product),
        );
      
      case favorites:
        return MaterialPageRoute(builder: (_) => const FavoritesScreen());
      
      case '/settings':
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }

  // Helper methods for navigation
  static void navigateToOnboarding(BuildContext context) {
    Navigator.pushReplacementNamed(context, onboarding);
  }

  static void navigateToLogin(BuildContext context) {
    Navigator.pushNamed(context, login);
  }

  static void navigateToRegister(BuildContext context) {
    Navigator.pushNamed(context, register);
  }

  static void navigateToProfileSetup(BuildContext context) {
    Navigator.pushReplacementNamed(context, profileSetup);
  }

  static void navigateToHome(BuildContext context) {
    Navigator.pushReplacementNamed(context, home);
  }

  static void navigateToSearch(BuildContext context) {
    Navigator.pushNamed(context, search);
  }

  static void navigateToFavorites(BuildContext context) {
    Navigator.pushNamed(context, favorites);
  }

  static void navigateToSettings(BuildContext context) {
    Navigator.pushNamed(context, settings);
  }

  static void navigateToItemDetail(BuildContext context, Map<String, dynamic> product) {
    Navigator.pushNamed(context, itemDetail, arguments: product);
  }

  static void navigateToProfile(BuildContext context) {
    Navigator.pushNamed(context, profileView);
  }
}
