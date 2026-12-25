import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:forme/core/constants/supabase_config.dart';
import 'package:forme/models/login_model.dart';
import 'package:forme/models/register_model.dart';

class AuthRepository {
  AuthRepository([GoTrueClient? auth]) : _auth = auth ?? Supabase.instance.client.auth;

  final GoTrueClient _auth;

  User? get currentUser => _auth.currentUser;
  Stream<AuthState> get changes => _auth.onAuthStateChange;

  Future<AuthResponse> signIn(LoginModel model) =>
      _auth.signInWithPassword(email: model.email, password: model.password);

  Future<AuthResponse> signUp(RegisterModel model) => _auth.signUp(
        email: model.email,
        password: model.password,
        data: {'full_name': model.fullName},
      );

  Future<void> sendRecoveryCode(String email) => _auth.resetPasswordForEmail(email);

  Future<void> resendSignUpCode(String email) =>
      _auth.resend(type: OtpType.signup, email: email);

  Future<AuthResponse> verifyCode(String email, String code, OtpType type) =>
      _auth.verifyOTP(email: email, token: code, type: type);

  Future<void> updatePassword(String password) =>
      _auth.updateUser(UserAttributes(password: password));

  Future<bool> signInWithProvider(OAuthProvider provider) => _auth.signInWithOAuth(
        provider,
        redirectTo: kIsWeb ? null : SupabaseConfig.redirectUrl,
      );

  Future<void> signOut() => _auth.signOut();
}
