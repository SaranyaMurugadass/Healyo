import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/lab_test_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/booking_history_screen.dart';
import 'screens/lab_test_details_screen.dart';
import 'models/lab_test_model.dart';

class Routes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String labTests = '/lab-tests';
  static const String profile = '/profile';
  static const String bookingHistory = '/booking-history';
  static const String labTestDetails = '/lab-test-details';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case labTests:
        return MaterialPageRoute(builder: (_) => const LabTestScreen());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case bookingHistory:
        return MaterialPageRoute(builder: (_) => const BookingHistoryScreen());
      case labTestDetails:
        final test = settings.arguments as LabTest;
        return MaterialPageRoute(
          builder: (_) => LabTestDetailsScreen(test: test),
        );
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
}
