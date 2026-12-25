import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:forme/controllers/auth/auth_listener.dart';
import 'package:forme/core/constants/app_assets.dart';
import 'package:forme/core/responsive/responsive.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/theme/app_dimens.dart';
import 'package:forme/core/widgets/brand_logo.dart';
import 'package:forme/core/widgets/room_photo.dart';

class AuthScaffold extends StatelessWidget {
  const AuthScaffold({super.key, required this.children, required this.footer});

  final List<Widget> children;
  final Widget footer;

  @override
  Widget build(BuildContext context) {
    final form = SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: AppSizes.formMaxWidth,
                minHeight: constraints.maxHeight,
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 8, AppSpacing.lg, 12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [const _TopBar(), const SizedBox(height: AppSpacing.lg), ...children],
                    ),
                    Padding(padding: const EdgeInsets.only(top: AppSpacing.lg), child: footer),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    return Scaffold(
      body: AuthListener(
        child: context.isExpanded
            ? Row(children: [const Expanded(child: RoomPhoto()), Expanded(child: form)])
            : form,
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (Navigator.canPop(context))
          IconButton(
            tooltip: 'Back',
            onPressed: () => Navigator.maybePop(context),
            style: IconButton.styleFrom(
              backgroundColor: AppColors.surface,
              side: const BorderSide(color: AppColors.border),
              fixedSize: const Size(40, 40),
              padding: EdgeInsets.zero,
            ),
            icon: SvgPicture.asset(AppAssets.back, width: 19, height: 19),
          ),
        const Spacer(),
        const BrandLogo(),
      ],
    );
  }
}
