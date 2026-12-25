abstract final class Validators {
  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String? name(String? value) =>
      (value?.trim().length ?? 0) < 2 ? 'Enter your full name' : null;

  static String? email(String? value) =>
      _email.hasMatch(value?.trim() ?? '') ? null : 'Enter a valid email address';

  static String? loginPassword(String? value) =>
      (value ?? '').isEmpty ? 'Enter your password' : null;

  static String? newPassword(String? value) =>
      (value?.length ?? 0) < 8 ? 'At least 8 characters' : null;
}
