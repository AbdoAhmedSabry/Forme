import 'package:flutter/widgets.dart';

class ForgotPasswordController {
  final formKey = GlobalKey<FormState>();
  final email = TextEditingController();

  String? submit() => formKey.currentState!.validate() ? email.text.trim() : null;

  void dispose() => email.dispose();
}
