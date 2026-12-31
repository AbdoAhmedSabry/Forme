import 'package:forme/views/home/home_view.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:forme/core/widgets/fade_in.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:forme/controllers/splash_controller.dart';
import 'package:forme/core/constants/app_assets.dart';
import 'package:forme/core/routes/app_routes.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/theme/app_text_styles.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  final _controller = SplashController();

  @override
  void initState() {
    super.initState();
    _controller.start(() {
      if (Supabase.instance.client.auth.currentUser == null) {
        Navigator.pushReplacementNamed(context, AppRoutes.onboarding);
      } else {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeView()));
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.primaryDark,
        body: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: FadeIn(
              index: 4,
              child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(color: AppColors.emblemBorder),
                  ),
                  child: SvgPicture.asset(AppAssets.archSplash, width: 72, height: 72),
                ),
                const SizedBox(height: 20),
                Text('forme.', style: AppTextStyles.wordmark),
                const SizedBox(height: 13),
                Text('ROOM FOR BETTER LIVING', style: AppTextStyles.signature),
              ],
            ),
            ),
          ),
        ),
      ),
    );
  }
}
