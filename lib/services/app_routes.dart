import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../pages/app_shell_page.dart';
import '../pages/facility_details_page.dart';
import '../pages/login_page.dart';
import '../pages/register_page.dart';
import '../pages/logout_page.dart';
import '../pages/settings_page.dart';
import 'models.dart';

class AppRoutes {
  const AppRoutes._();

  static const String root = '/';
  static const String home = '/home';
  static const String students = '/students';
  static const String about = '/about';
  static const String facilityDetails = '/facility-details';
  static const String settings = '/settings';
  static const String logout = '/logout';
  static const String login = '/login';
  static const String register = '/register';

  static String routeForTab(int index) {
    switch (index) {
      case 0:
        return home;
      case 1:
        return students;
      case 2:
        return about;
      default:
        return home;
    }
  }

  static Route<dynamic> onGenerateRoute(RouteSettings settingsData) {
    switch (settingsData.name) {
      case root:
        if (_isAuthenticated) {
          return _shellRoute(index: 0, routeName: home);
        }
        return _loginRoute();
      case login:
        return _loginRoute();
      case register:
        return MaterialPageRoute<void>(
          builder: (_) => const RegisterPage(),
          settings: const RouteSettings(name: register),
        );
      case home:
        return _protectedShellRoute(index: 0, routeName: home);
      case students:
        return _protectedShellRoute(index: 1, routeName: students);
      case about:
        return _protectedShellRoute(index: 2, routeName: about);
      case facilityDetails:
        if (!_isAuthenticated) {
          return _loginRoute();
        }
        final Facility? facility = settingsData.arguments as Facility?;
        if (facility == null) {
          return _errorRoute('Facility details are not available.');
        }
        return MaterialPageRoute<void>(
          builder: (_) => FacilityDetailsPage(facility: facility),
          settings: const RouteSettings(name: facilityDetails),
        );
      case settings:
        if (!_isAuthenticated) {
          return _loginRoute();
        }
        return MaterialPageRoute<void>(
          builder: (_) => const SettingsPage(),
          settings: const RouteSettings(name: settings),
        );
      case logout:
        if (!_isAuthenticated) {
          return _loginRoute();
        }
        return MaterialPageRoute<void>(
          builder: (_) => const LogoutPage(),
          settings: const RouteSettings(name: logout),
        );
      default:
        return _errorRoute('Page not found: ${settingsData.name}');
    }
  }

  static bool get _isAuthenticated {
    try {
      return FirebaseAuth.instance.currentUser != null;
    } catch (_) {
      return false;
    }
  }

  static Route<dynamic> _protectedShellRoute({
    required int index,
    required String routeName,
  }) {
    if (!_isAuthenticated) {
      return _loginRoute();
    }
    return _shellRoute(index: index, routeName: routeName);
  }

  static Route<dynamic> _shellRoute({
    required int index,
    required String routeName,
  }) {
    return MaterialPageRoute<void>(
      builder: (_) => AppShellPage(initialIndex: index),
      settings: RouteSettings(name: routeName),
    );
  }

  static Route<dynamic> _loginRoute() {
    return MaterialPageRoute<void>(
      builder: (_) => const LoginPage(),
      settings: const RouteSettings(name: login),
    );
  }

  static Route<dynamic> _errorRoute(String message) {
    return MaterialPageRoute<void>(
      builder: (_) {
        return Scaffold(
          appBar: AppBar(title: const Text('Navigation Error')),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
        );
      },
    );
  }
}
