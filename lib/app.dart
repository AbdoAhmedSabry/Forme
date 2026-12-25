import 'package:flutter/material.dart';

import 'package:forme/core/routes/app_routes.dart';
import 'package:forme/core/theme/app_theme.dart';

class FormeApp extends StatelessWidget {
  const FormeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Forme',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
