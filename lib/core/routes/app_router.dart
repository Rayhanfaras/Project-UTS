import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import Pages
import '../features/auth/presentation/pages/login_page.dart';
import '../features/auth/presentation/pages/Register_page.dart';
import '../features/auth/presentation/pages/Verify_email_page.dart';
import '../features/auth/presentation/pages/dashboard_page.dart';

// Import Providers & Models
import '../features/auth/presentation/providers/auth_provider.dart';

class AppRouter {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String verifyEmail = '/verify-email';
  static const String dashboard = '/dashboard';

  static Map<String, WidgetBuilder> get routes => {
    // splash:      (_) => const SplashPage(),
    login: (_) => const LoginPage(),
    register: (_) => const RegisterPage(),
    verifyEmail: (_) => const VerifyEmailPage(),

    // Dashboard dibungkus AuthGuard (Si Satpam)
    dashboard: (_) => const AuthGuard(child: DashboardPage()),
  };
}

// --- TULIS KODE INI DI BAWAH CLASS APPROUTER (Masih di file yang sama) ---

class AuthGuard extends StatelessWidget {
  final Widget child;
  const AuthGuard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    // Memantau status login dari AuthProvider
    // Status ini didapat setelah login sukses atau cek token di awal
    final status = context.watch<AuthProvider>().status;

    return switch (status) {
      AuthStatus.authenticated => child, // Jika OK, tampilkan Dashboard
      AuthStatus.emailNotVerified =>
        const VerifyEmailPage(), // Jika login tapi belum klik link email
      _ => const LoginPage(), // Jika belum login, tendang ke Login Page
    };
  }
}
