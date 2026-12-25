import 'package:flutter/widgets.dart';

import 'package:forme/core/constants/app_config.dart';

class VerificationController {
  final code = TextEditingController();
  final focusNode = FocusNode();

  bool get isComplete => code.text.length == AppConfig.otpLength;

  void dispose() {
    code.dispose();
    focusNode.dispose();
  }
}
