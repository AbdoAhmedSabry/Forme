import 'package:forme/core/cache/local_cache.dart';
import 'package:forme/models/user_profile.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileRepository {
  GoTrueClient get auth => Supabase.instance.client.auth;

  UserProfile? cached() {
    final data = LocalCache.read('profile') as Map<String, dynamic>?;
    return data == null ? null : UserProfile.fromMap(data);
  }

  Future<UserProfile> getProfile() async => store((await auth.getUser()).user!);

  Future<UserProfile> saveName(String name) async =>
      store((await auth.updateUser(UserAttributes(data: {'full_name': name}))).user!);

  Future<UserProfile> store(User user) async {
    final data = {'name': user.userMetadata?['full_name'], 'email': user.email};
    await LocalCache.save('profile', data);
    return UserProfile.fromMap(data);
  }

  Future<void> logout() async {
    await auth.signOut();
    await LocalCache.clear();
  }
}
