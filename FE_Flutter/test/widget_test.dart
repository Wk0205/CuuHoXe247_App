import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cuu_ho_xe_app/core/theme/app_theme.dart';
import 'package:cuu_ho_xe_app/features/auth/providers/auth_provider.dart';
import 'package:cuu_ho_xe_app/features/auth/screens/login_screen.dart';
import 'package:cuu_ho_xe_app/features/auth/screens/register_screen.dart';
import 'package:cuu_ho_xe_app/features/auth/screens/splash_screen.dart';
import 'package:cuu_ho_xe_app/features/auth/screens/welcome_screen.dart';

Widget _wrapWithApp(Widget child) {
  return ChangeNotifierProvider(
    create: (_) => AuthProvider(),
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: child,
    ),
  );
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('SplashScreen renders brand title and indicator', (tester) async {
    await tester.pumpWidget(_wrapWithApp(const SplashScreen()));
    expect(find.text('CỨU HỘ 24/7'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('WelcomeScreen renders highlights and action buttons', (tester) async {
    await tester.pumpWidget(_wrapWithApp(const WelcomeScreen()));
    expect(find.text('Đăng nhập ngay'), findsOneWidget);
    expect(find.text('Tạo tài khoản mới'), findsOneWidget);
  });

  testWidgets('LoginScreen renders login form and register link', (tester) async {
    await tester.pumpWidget(_wrapWithApp(const LoginScreen()));
    expect(find.text('Đăng nhập hệ thống'), findsOneWidget);
    expect(find.text('Đăng ký'), findsOneWidget);
  });

  testWidgets('RegisterScreen renders role selector and form', (tester) async {
    await tester.pumpWidget(_wrapWithApp(const RegisterScreen()));
    expect(find.text('Đăng ký tài khoản'), findsOneWidget);
    expect(find.text('Khách hàng'), findsOneWidget);
    expect(find.text('Thợ / Gara'), findsOneWidget);
  });
}
