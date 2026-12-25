import 'package:flutter/widgets.dart';

import 'package:forme/models/login_model.dart';

class LoginController {
  final formKey = GlobalKey<FormState>();
  final email = TextEditingController();
  final password = TextEditingController();

  LoginModel? submit() {
    if (!formKey.currentState!.validate()) return null;
    return LoginModel(email: email.text.trim(), password: password.text);
  }

  void dispose() {
    email.dispose();
    password.dispose();
  }
}
