import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/controllers/auth/auth_cubit.dart';
import 'package:flutter/material.dart';

import 'package:forme/controllers/login_controller.dart';
import 'package:forme/core/constants/app_assets.dart';
import 'package:forme/core/routes/app_routes.dart';
import 'package:forme/core/theme/app_dimens.dart';
import 'package:forme/core/theme/app_text_styles.dart';
import 'package:forme/core/utils/validators.dart';
import 'package:forme/core/widgets/account_switch.dart';
import 'package:forme/core/widgets/app_text_field.dart';
import 'package:forme/core/widgets/auth_header.dart';
import 'package:forme/core/widgets/auth_scaffold.dart';
import 'package:forme/core/widgets/social_button.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _controller = LoginController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final model = _controller.submit();
    if (model != null) context.read<AuthCubit>().login(model);
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      footer: AccountSwitch(
        question: 'New to Forme?',
        action: 'Create an account',
        onTap: () => Navigator.pushNamed(context, AppRoutes.register),
      ),
      children: [
        const AuthHeader(
          eyebrow: 'MEMBER ACCESS',
          title: 'Welcome back',
          subtitle: 'Log in to find your favorites and make yourself at home.',
        ),
        const SizedBox(height: AppSpacing.lg),
        Form(
          key: _controller.formKey,
          child: AutofillGroup(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  label: 'Email address',
                  hint: 'you@example.com',
                  controller: _controller.email,
                  validator: Validators.email,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email],
                ),
                const SizedBox(height: 13),
                AppTextField(
                  label: 'Password',
                  hint: 'Enter your password',
                  controller: _controller.password,
                  validator: Validators.loginPassword,
                  isPassword: true,
                  autofillHints: const [AutofillHints.password],
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _submit(),
                ),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: () => Navigator.pushNamed(context, AppRoutes.forgotPassword),
                    child: const Text('Forgot password?'),
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                FilledButton(onPressed: _submit, child: const Text('Log in')),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            const Expanded(child: Divider()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
              child: Text('or continue with', style: AppTextStyles.caption),
            ),
            const Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            Expanded(
              child: SocialButton(
                label: 'Google',
                icon: AppAssets.google,
                onPressed: () => context.read<AuthCubit>().signInWithGoogle(),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: SocialButton(
                label: 'Apple',
                icon: AppAssets.apple,
                onPressed: () => context.read<AuthCubit>().signInWithApple(),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
