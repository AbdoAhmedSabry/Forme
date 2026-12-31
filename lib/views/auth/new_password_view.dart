import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/controllers/auth/auth_cubit.dart';
import 'package:forme/core/utils/validators.dart';
import 'package:forme/core/widgets/app_text_field.dart';
import 'package:forme/core/widgets/auth_header.dart';
import 'package:forme/core/widgets/auth_scaffold.dart';

class NewPasswordView extends StatefulWidget {
  const NewPasswordView({super.key});

  @override
  State<NewPasswordView> createState() => _NewPasswordViewState();
}

class _NewPasswordViewState extends State<NewPasswordView> {
  final formKey = GlobalKey<FormState>();
  final password = TextEditingController();
  final confirm = TextEditingController();

  @override
  void dispose() {
    password.dispose();
    confirm.dispose();
    super.dispose();
  }

  void save() {
    if (formKey.currentState!.validate()) context.read<AuthCubit>().updatePassword(password.text);
  }

  @override
  Widget build(BuildContext context) => AuthScaffold(
        footer: FilledButton(onPressed: save, child: const Text('Save password')),
        children: [
          const AuthHeader(eyebrow: 'ACCOUNT RECOVERY', title: 'New password', subtitle: 'Choose a password with at least 8 characters.'),
          const SizedBox(height: 24),
          Form(
            key: formKey,
            child: Column(
              children: [
                AppTextField(label: 'Password', hint: 'At least 8 characters', controller: password, validator: Validators.newPassword, isPassword: true),
                const SizedBox(height: 12),
                AppTextField(
                  label: 'Confirm password',
                  hint: 'Re-enter your password',
                  controller: confirm,
                  validator: (value) => value == password.text ? null : 'Passwords do not match',
                  isPassword: true,
                ),
              ],
            ),
          ),
        ],
      );
}
