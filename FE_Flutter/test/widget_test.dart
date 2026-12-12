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
import 'package:cuu_ho_xe_app/features/customer/customer_shell.dart';
import 'package:cuu_ho_xe_app/features/customer/history/customer_history_screen.dart';
import 'package:cuu_ho_xe_app/features/customer/home/customer_home_screen.dart';
import 'package:cuu_ho_xe_app/features/shared/profile/profile_screen.dart';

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

  testWidgets('CustomerShell renders 4 bottom navigation tabs', (tester) async {
    await tester.pumpWidget(_wrapWithApp(const CustomerShell()));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Khám phá'), findsOneWidget);
    expect(find.text('Xe của tôi'), findsOneWidget);
    expect(find.text('Lịch sử SOS'), findsOneWidget);
    expect(find.text('Tài khoản'), findsOneWidget);
  });

  testWidgets('CustomerHomeScreen renders SOS banner and incident categories', (tester) async {
    await tester.pumpWidget(_wrapWithApp(const CustomerHomeScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('GỌI CỨU HỘ NGAY'), findsOneWidget);
    expect(find.text('Chọn nhanh loại sự cố'), findsOneWidget);
  });

  testWidgets('CustomerHistoryScreen renders status filters', (tester) async {
    await tester.pumpWidget(_wrapWithApp(const CustomerHistoryScreen()));
    expect(find.text('Lịch sử cứu hộ SOS'), findsOneWidget);
    expect(find.text('Tất cả'), findsOneWidget);
    expect(find.text('Hoàn thành'), findsOneWidget);
  });

  testWidgets('ProfileScreen renders profile actions', (tester) async {
    await tester.pumpWidget(_wrapWithApp(const ProfileScreen()));
    expect(find.text('Tài khoản của tôi'), findsOneWidget);
    expect(find.text('Chỉnh sửa hồ sơ cá nhân'), findsOneWidget);
    expect(find.text('Đổi mật khẩu'), findsOneWidget);
  });
}
