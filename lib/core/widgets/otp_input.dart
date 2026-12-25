import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:forme/core/constants/app_config.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/theme/app_dimens.dart';
import 'package:forme/core/theme/app_text_styles.dart';

class OtpInput extends StatelessWidget {
  const OtpInput({super.key, required this.controller, required this.focusNode});

  final TextEditingController controller;
  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.otpBoxHeight,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ListenableBuilder(
            listenable: Listenable.merge([controller, focusNode]),
            builder: (context, _) {
              final code = controller.text;
              return Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < AppConfig.otpLength; i++) ...[
                    if (i > 0) const SizedBox(width: AppSpacing.xs),
                    Expanded(
                      child: _Box(
                        digit: i < code.length ? code[i] : '',
                        active: focusNode.hasFocus && i == code.length,
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
          Opacity(
            opacity: 0,
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              autofocus: true,
              showCursor: false,
              keyboardType: TextInputType.number,
              autofillHints: const [AutofillHints.oneTimeCode],
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(AppConfig.otpLength),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Box extends StatelessWidget {
  const _Box({required this.digit, required this.active});

  final String digit;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.input),
        border: Border.all(
          color: active ? AppColors.primary : AppColors.border,
          width: active ? 1.5 : 1,
        ),
      ),
      child: Text(digit, style: AppTextStyles.otpDigit),
    );
  }
}
