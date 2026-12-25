import 'package:flutter/widgets.dart';

import 'package:forme/core/utils/validators.dart';
import 'package:forme/models/register_model.dart';

class RegisterController {
  final formKey = GlobalKey<FormState>();
  final fullName = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();
  final acceptedTerms = ValueNotifier(false);

  String? validateConfirm(String? value) {
    if ((value ?? '').isEmpty) return Validators.newPassword(value);
    return value == password.text ? null : 'Passwords do not match';
  }

  RegisterModel? submit() {
    if (!formKey.currentState!.validate()) return null;
    return RegisterModel(
      fullName: fullName.text.trim(),
      email: email.text.trim(),
      password: password.text,
    );
  }

  void dispose() {
    fullName.dispose();
    email.dispose();
    password.dispose();
    confirmPassword.dispose();
    acceptedTerms.dispose();
  }
}
