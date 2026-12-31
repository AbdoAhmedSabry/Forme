class UserProfile {
  UserProfile.fromMap(Map<String, dynamic> map)
      : name = map['name'] ?? '',
        email = map['email'] ?? '';

  final String name;
  final String email;
}
