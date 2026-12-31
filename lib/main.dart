import 'package:forme/core/cache/local_cache.dart';
import 'package:forme/controllers/shop/shop_cubit.dart';
import 'package:forme/services/shop_repository.dart';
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
  await LocalCache.init();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit(AuthRepository())),
        BlocProvider(create: (_) => ShopCubit(ShopRepository())),
      ],
      child: const FormeApp(),
    ),
  );
}
