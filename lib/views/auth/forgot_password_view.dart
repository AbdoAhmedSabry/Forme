import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/controllers/auth/auth_cubit.dart';
import 'package:flutter/material.dart';

import 'package:forme/controllers/forgot_password_controller.dart';
import 'package:forme/core/constants/app_assets.dart';
import 'package:forme/core/constants/app_config.dart';
import 'package:forme/core/theme/app_dimens.dart';
import 'package:forme/core/utils/validators.dart';
import 'package:forme/core/widgets/account_switch.dart';
import 'package:forme/core/widgets/app_text_field.dart';
import 'package:forme/core/widgets/auth_header.dart';
import 'package:forme/core/widgets/auth_scaffold.dart';
import 'package:forme/core/widgets/icon_badge.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final _controller = ForgotPasswordController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final email = _controller.submit();
    if (email != null) context.read<AuthCubit>().sendRecoveryCode(email);
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      footer: AccountSwitch(
        question: 'Remember your password?',
        action: 'Back to log in',
        onTap: () => Navigator.maybePop(context),
      ),
      children: [
        const Align(
          alignment: AlignmentDirectional.centerStart,
          child: IconBadge(asset: AppAssets.lock),
        ),
        const SizedBox(height: AppSpacing.lg),
        const AuthHeader(
          eyebrow: 'ACCOUNT RECOVERY',
          title: 'Forgot your password?',
          subtitle: 'Enter the email associated with your account. '
              'We’ll send a ${AppConfig.otpLength}-digit verification code.',
        ),
        const SizedBox(height: AppSpacing.lg),
        Form(
          key: _controller.formKey,
          child: AppTextField(
            label: 'Email address',
            hint: 'you@example.com',
            controller: _controller.email,
            validator: Validators.email,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        FilledButton(onPressed: _submit, child: const Text('Send code')),
      ],
    );
  }
}
