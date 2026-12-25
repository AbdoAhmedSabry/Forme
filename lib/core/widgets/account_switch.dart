import 'package:flutter/material.dart';

import 'package:forme/core/theme/app_text_styles.dart';

class AccountSwitch extends StatelessWidget {
  const AccountSwitch({super.key, required this.question, required this.action, required this.onTap});

  final String question;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(question, style: AppTextStyles.linkMuted),
        TextButton(onPressed: onTap, child: Text(action)),
      ],
    );
  }
}
