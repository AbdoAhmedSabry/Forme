import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:forme/models/login_model.dart';
import 'package:forme/models/register_model.dart';
import 'package:forme/services/auth_repository.dart';
import 'package:forme/controllers/auth/auth_view_state.dart';

class AuthCubit extends Cubit<AuthViewState> {
  AuthCubit(this._repository) : super(const AuthInitial()) {
    _subscription = _repository.changes.listen(
      _onAuthChange,
      onError: (Object error) => emit(AuthFailure(_message(error))),
    );
  }

  final AuthRepository _repository;
  late final StreamSubscription<AuthState> _subscription;
  bool _awaitingOAuth = false;

  void checkSession() {
    final user = _repository.currentUser;
    emit(user == null ? const Unauthenticated() : Authenticated(user));
  }

  Future<void> login(LoginModel model) => _run(() async {
        final response = await _repository.signIn(model);
        return Authenticated(response.user!);
      });

  Future<void> register(RegisterModel model) => _run(() async {
        final response = await _repository.signUp(model);
        return response.session == null
            ? SignUpCodeSent(model.email)
            : Authenticated(response.user!);
      });

  Future<void> sendRecoveryCode(String email) => _run(() async {
        await _repository.sendRecoveryCode(email);
        return RecoveryCodeSent(email);
      });

  Future<void> verifySignUp(String email, String code) => _run(() async {
        final response = await _repository.verifyCode(email, code, OtpType.signup);
        return Authenticated(response.user!);
      });

  Future<void> verifyRecovery(String email, String code) => _run(() async {
        await _repository.verifyCode(email, code, OtpType.recovery);
        return const RecoveryVerified();
      });

  Future<void> resendSignUpCode(String email) => _run(() async {
        await _repository.resendSignUpCode(email);
        return SignUpCodeSent(email);
      });

  Future<void> updatePassword(String password) => _run(() async {
        await _repository.updatePassword(password);
        await _repository.signOut();
        return const PasswordUpdated();
      });

  Future<void> signInWithGoogle() => _oauth(OAuthProvider.google);

  Future<void> signInWithApple() => _oauth(OAuthProvider.apple);

  Future<void> signOut() => _run(() async {
        await _repository.signOut();
        return const Unauthenticated();
      });

  Future<void> _oauth(OAuthProvider provider) => _run(() async {
        _awaitingOAuth = true;
        final launched = await _repository.signInWithProvider(provider);
        return launched ? const AuthInitial() : const AuthFailure('Could not open sign-in page');
      });

  void _onAuthChange(AuthState data) {
    final user = data.session?.user;
    if (_awaitingOAuth && data.event == AuthChangeEvent.signedIn && user != null) {
      _awaitingOAuth = false;
      emit(Authenticated(user));
    }
  }

  Future<void> _run(Future<AuthViewState> Function() action) async {
    if (state is AuthLoading) return;
    emit(const AuthLoading());
    try {
      emit(await action());
    } catch (error) {
      emit(AuthFailure(_message(error)));
    }
  }

  String _message(Object error) =>
      error is AuthException ? error.message : 'Something went wrong. Please try again.';

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
