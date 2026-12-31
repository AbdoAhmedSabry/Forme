import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/models/user_profile.dart';
import 'package:forme/services/profile_repository.dart';

class ProfileCubit extends Cubit<UserProfile?> {
  ProfileCubit(this.repository) : super(repository.cached());

  final ProfileRepository repository;

  Future<bool> load() => _run(() async => emit(await repository.getProfile()));

  Future<bool> save(String name) => _run(() async => emit(await repository.saveName(name)));

  Future<bool> logout() => _run(repository.logout);

  Future<bool> _run(Future<void> Function() action) async {
    try {
      await action();
      return true;
    } catch (error) {
      debugPrint('$error');
      return false;
    }
  }
}
