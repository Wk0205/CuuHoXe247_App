import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/providers/auth_provider.dart';
import 'features/auth/screens/splash_screen.dart';
import 'features/auth/screens/welcome_screen.dart';
import 'features/home/home_placeholder_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CuuHoXeApp());
}

class CuuHoXeApp extends StatelessWidget {
  const CuuHoXeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()..initAuth()),
      ],
      child: MaterialApp(
        title: 'Cứu Hộ Xe 24/7',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const _AuthGate(),
      ),
    );
  }
}

class _AuthGate extends StatelessWidget {
  const _AuthGate();

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    if (!auth.isInitialized) {
      return const SplashScreen();
    }

    if (!auth.isAuthenticated || auth.user == null) {
      return const WelcomeScreen();
    }

    return const HomePlaceholderScreen();
  }
}
