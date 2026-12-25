import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/controllers/auth/auth_cubit.dart';
import 'package:flutter/material.dart';

import 'package:forme/controllers/verification_controller.dart';
import 'package:forme/core/constants/app_assets.dart';
import 'package:forme/core/constants/app_config.dart';
import 'package:forme/core/theme/app_dimens.dart';
import 'package:forme/core/utils/messages.dart';
import 'package:forme/core/widgets/account_switch.dart';
import 'package:forme/core/widgets/auth_header.dart';
import 'package:forme/core/widgets/auth_scaffold.dart';
import 'package:forme/core/widgets/icon_badge.dart';
import 'package:forme/core/widgets/otp_input.dart';
import 'package:forme/models/verification_args.dart';

class VerificationView extends StatefulWidget {
  const VerificationView({super.key, required this.args});

  final VerificationArgs args;

  @override
  State<VerificationView> createState() => _VerificationViewState();
}

class _VerificationViewState extends State<VerificationView> {
  final _controller = VerificationController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _verify() {
    if (!_controller.isComplete) {
      showMessage(context, 'Enter the full code');
      return;
    }
    final cubit = context.read<AuthCubit>();
    final code = _controller.code.text;
    widget.args.isSignUp
        ? cubit.verifySignUp(widget.args.email, code)
        : cubit.verifyRecovery(widget.args.email, code);
  }

  void _resend() {
    final cubit = context.read<AuthCubit>();
    widget.args.isSignUp
        ? cubit.resendSignUpCode(widget.args.email)
        : cubit.sendRecoveryCode(widget.args.email);
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      footer: AccountSwitch(
        question: 'Didn’t get the code?',
        action: 'Resend code',
        onTap: _resend,
      ),
      children: [
        const Align(
          alignment: AlignmentDirectional.centerStart,
          child: IconBadge(asset: AppAssets.mail),
        ),
        const SizedBox(height: AppSpacing.lg),
        AuthHeader(
          eyebrow: widget.args.isSignUp ? 'MEMBER ACCESS' : 'ACCOUNT RECOVERY',
          title: 'Check your inbox',
          subtitle: 'Enter the ${AppConfig.otpLength}-digit code sent to ${widget.args.email}.',
        ),
        const SizedBox(height: AppSpacing.lg),
        OtpInput(controller: _controller.code, focusNode: _controller.focusNode),
        const SizedBox(height: AppSpacing.lg),
        FilledButton(
          onPressed: _verify,
          child: const Text('Verify code'),
        ),
      ],
    );
  }
}
