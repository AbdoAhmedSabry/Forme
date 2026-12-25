import 'package:flutter/material.dart';

import 'package:forme/models/verification_args.dart';
import 'package:forme/views/auth/forgot_password_view.dart';
import 'package:forme/views/auth/login_view.dart';
import 'package:forme/views/auth/register_view.dart';
import 'package:forme/views/auth/verification_view.dart';
import 'package:forme/views/onboarding/onboarding_view.dart';
import 'package:forme/views/splash/splash_view.dart';

abstract final class AppRoutes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';
  static const verification = '/verification';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final page = switch (settings.name) {
      onboarding => const OnboardingView(),
      login => const LoginView(),
      register => const RegisterView(),
      forgotPassword => const ForgotPasswordView(),
      verification => VerificationView(args: settings.arguments! as VerificationArgs),
      _ => const SplashView(),
    };
    return MaterialPageRoute(builder: (_) => page, settings: settings);
  }
}
