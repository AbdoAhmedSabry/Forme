import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/controllers/auth/auth_cubit.dart';
import 'package:flutter/material.dart';

import 'package:forme/controllers/register_controller.dart';
import 'package:forme/core/routes/app_routes.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/theme/app_dimens.dart';
import 'package:forme/core/theme/app_text_styles.dart';
import 'package:forme/core/utils/messages.dart';
import 'package:forme/core/utils/validators.dart';
import 'package:forme/core/widgets/account_switch.dart';
import 'package:forme/core/widgets/app_text_field.dart';
import 'package:forme/core/widgets/auth_header.dart';
import 'package:forme/core/widgets/auth_scaffold.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _controller = RegisterController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final model = _controller.submit();
    if (model == null) return;
    if (!_controller.acceptedTerms.value) {
      showMessage(context, 'Please accept the Terms and Privacy Policy');
      return;
    }
    context.read<AuthCubit>().register(model);
  }

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: 11);
    return AuthScaffold(
      footer: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FilledButton(onPressed: _submit, child: const Text('Create account')),
          const SizedBox(height: AppSpacing.xs),
          AccountSwitch(
            question: 'Already a member?',
            action: 'Log in',
            onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.login),
          ),
        ],
      ),
      children: [
        const AuthHeader(
          eyebrow: 'MEMBER ACCESS',
          title: 'Create your account',
          subtitle: 'Save the pieces you love and check out faster.',
        ),
        const SizedBox(height: AppSpacing.md),
        Form(
          key: _controller.formKey,
          child: AutofillGroup(
            child: Column(
              children: [
                AppTextField(
                  label: 'Full name',
                  hint: 'Alex Morgan',
                  controller: _controller.fullName,
                  validator: Validators.name,
                  autofillHints: const [AutofillHints.name],
                ),
                gap,
                AppTextField(
                  label: 'Email address',
                  hint: 'you@example.com',
                  controller: _controller.email,
                  validator: Validators.email,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email],
                ),
                gap,
                AppTextField(
                  label: 'Password',
                  hint: 'At least 8 characters',
                  controller: _controller.password,
                  validator: Validators.newPassword,
                  isPassword: true,
                  autofillHints: const [AutofillHints.newPassword],
                ),
                gap,
                AppTextField(
                  label: 'Confirm password',
                  hint: 'Re-enter your password',
                  controller: _controller.confirmPassword,
                  validator: _controller.validateConfirm,
                  isPassword: true,
                  textInputAction: TextInputAction.done,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        ValueListenableBuilder(
          valueListenable: _controller.acceptedTerms,
          builder: (context, accepted, _) => CheckboxListTile(
            value: accepted,
            onChanged: (value) => _controller.acceptedTerms.value = value ?? false,
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            visualDensity: VisualDensity.compact,
            side: const BorderSide(color: AppColors.borderStrong),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.checkbox)),
            title: Text.rich(
              TextSpan(
                style: AppTextStyles.caption,
                children: const [
                  TextSpan(text: 'I agree to the '),
                  TextSpan(text: 'Terms of Service', style: _underline),
                  TextSpan(text: ' and '),
                  TextSpan(text: 'Privacy Policy', style: _underline),
                  TextSpan(text: '.'),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  static const _underline = TextStyle(color: AppColors.primary, decoration: TextDecoration.underline);
}
