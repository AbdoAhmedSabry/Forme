import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:forme/app.dart';
import 'package:forme/controllers/auth/auth_cubit.dart';
import 'package:forme/core/constants/supabase_config.dart';
import 'package:forme/services/auth_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: SupabaseConfig.url,
    publishableKey: SupabaseConfig.publishableKey,
  );
  runApp(
    BlocProvider(
      create: (_) => AuthCubit(AuthRepository()),
      child: const FormeApp(),
    ),
  );
}
