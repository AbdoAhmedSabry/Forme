import 'package:supabase_flutter/supabase_flutter.dart' show User;

sealed class AuthViewState {
  const AuthViewState();
}

class AuthInitial extends AuthViewState {
  const AuthInitial();
}

class AuthLoading extends AuthViewState {
  const AuthLoading();
}

class Authenticated extends AuthViewState {
  const Authenticated(this.user);
  final User user;
}

class Unauthenticated extends AuthViewState {
  const Unauthenticated();
}

class SignUpCodeSent extends AuthViewState {
  const SignUpCodeSent(this.email);
  final String email;
}

class RecoveryCodeSent extends AuthViewState {
  const RecoveryCodeSent(this.email);
  final String email;
}

class RecoveryVerified extends AuthViewState {
  const RecoveryVerified();
}

class PasswordUpdated extends AuthViewState {
  const PasswordUpdated();
}

class AuthFailure extends AuthViewState {
  const AuthFailure(this.message);
  final String message;
}
