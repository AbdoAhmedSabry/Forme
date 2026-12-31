import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:forme/core/routes/app_routes.dart';
import 'package:forme/core/utils/messages.dart';
import 'package:forme/models/verification_args.dart';
import 'package:forme/controllers/auth/auth_cubit.dart';
import 'package:forme/controllers/auth/auth_view_state.dart';
import 'package:forme/views/auth/new_password_view.dart';
import 'package:forme/views/home/home_view.dart';

class AuthListener extends StatelessWidget {
  const AuthListener({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthViewState>(
      listenWhen: (_, __) => ModalRoute.of(context)?.isCurrent ?? false,
      listener: (context, state) {
        switch (state) {
          case AuthFailure(:final message):
            showMessage(context, message);
          case SignUpCodeSent(:final email):
            _openVerification(context, email, isSignUp: true);
          case RecoveryCodeSent(:final email):
            _openVerification(context, email, isSignUp: false);
          case Authenticated():
            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const HomeView()), (_) => false);
          case RecoveryVerified():
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const NewPasswordView()));
          case PasswordUpdated():
            showMessage(context, 'Password updated. Please log in.');
            Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false);
          default:
            break;
        }
      },
      builder: (context, state) => Stack(
        fit: StackFit.expand,
        children: [
          AbsorbPointer(absorbing: state is AuthLoading, child: child),
          if (state is AuthLoading)
            const Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(child: LinearProgressIndicator(minHeight: 2)),
            ),
        ],
      ),
    );
  }

  void _openVerification(BuildContext context, String email, {required bool isSignUp}) {
    if (ModalRoute.of(context)?.settings.name == AppRoutes.verification) {
      showMessage(context, 'A new code was sent');
      return;
    }
    Navigator.pushNamed(
      context,
      AppRoutes.verification,
      arguments: VerificationArgs(email: email, isSignUp: isSignUp),
    );
  }
}
