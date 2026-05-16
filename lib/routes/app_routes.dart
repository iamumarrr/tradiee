import 'package:flutter/material.dart';
import '../features/splash/presentation/screens/splash_screen.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/register_screen.dart';
import '../features/tradesman/presentation/screens/tradesman_detail_screen.dart';
import '../features/booking/presentation/screens/booking_screen.dart';
import '../features/chat/presentation/screens/chat_detail_screen.dart';
import '../features/profile/presentation/screens/profile_screen.dart';
import '../navigation/main_scaffold.dart';

class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const register = '/register';
  static const main = '/main';
  static const tradesmanDetail = '/tradesman-detail';
  static const booking = '/booking';
  static const chatDetail = '/chat-detail';
  static const profile = '/profile';

  static Map<String, WidgetBuilder> get routes => {
        splash: (_) => const SplashScreen(),
        login: (_) => const LoginScreen(),
        register: (_) => const RegisterScreen(),
        main: (_) => const MainScaffold(),
        tradesmanDetail: (_) => const TradesmanDetailScreen(),
        booking: (_) => const BookingScreen(),
        chatDetail: (_) => const ChatDetailScreen(),
        profile: (_) => const ProfileScreen(),
      };
}