import 'package:flutter/material.dart';

import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/booking/screens/booking_screen.dart';
import '../../features/booking/screens/my_bookings_screen.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/services/models/spa_service.dart';
import '../../features/services/screens/service_detail_screen.dart';
import '../../features/services/screens/services_screen.dart';
import '../../features/settings/screens/settings_screen.dart';
import '../../features/splash/screens/splash_screen.dart';

/// Named route definitions and generator.
class AppRouter {
  AppRouter._();

  // ─── Route names ──────────────────────────────────────────
  static const String splash = '/';
  static const String home = '/home';
  static const String services = '/services';
  static const String serviceDetail = '/service-detail';
  static const String booking = '/booking';
  static const String myBookings = '/my-bookings';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String settings = '/settings';

  // ─── Route generator ──────────────────────────────────────
  static Route<dynamic> generateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case splash:
        return _fadeRoute(const SplashScreen(), routeSettings);
      case home:
        return _fadeRoute(const HomeScreen(), routeSettings);
      case services:
        return _slideRoute(const ServicesScreen(), routeSettings);
      case serviceDetail:
        final service = routeSettings.arguments! as SpaService;
        return _slideRoute(
          ServiceDetailScreen(service: service),
          routeSettings,
        );
      case booking:
        final service = routeSettings.arguments! as SpaService;
        return _slideRoute(
          BookingScreen(service: service),
          routeSettings,
        );
      case myBookings:
        return _slideRoute(const MyBookingsScreen(), routeSettings);
      case login:
        return _slideRoute(const LoginScreen(), routeSettings);
      case register:
        return _slideRoute(const RegisterScreen(), routeSettings);
      case forgotPassword:
        return _slideRoute(const ForgotPasswordScreen(), routeSettings);
      case settings:
        return _slideRoute(const SettingsScreen(), routeSettings);
      default:
        return _fadeRoute(const HomeScreen(), routeSettings);
    }
  }

  // ─── Transition helpers ───────────────────────────────────
  static PageRouteBuilder<dynamic> _fadeRoute(
    Widget page,
    RouteSettings routeSettings,
  ) {
    return PageRouteBuilder(
      settings: routeSettings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  static PageRouteBuilder<dynamic> _slideRoute(
    Widget page,
    RouteSettings routeSettings,
  ) {
    return PageRouteBuilder(
      settings: routeSettings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(curved),
          child: FadeTransition(opacity: curved, child: child),
        );
      },
      transitionDuration: const Duration(milliseconds: 350),
    );
  }
}
