class UserModel {
  final String uid;
  final String email;
  final String name;
  final String role; // 'Employer' or 'Seeker'

  UserModel({
    required this.uid,
    required this.email,
    required this.name,
    required this.role,
  });

  // Convert Firestore Document -> Dart Object
  factory UserModel.fromMap(Map<String, dynamic> map, String uid) {
    return UserModel(
      uid: uid,
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      role: map['role'] ?? 'Seeker', // Default to Seeker if missing
    );
  }

  // Convert Dart Object -> Firestore (for Registration)
  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'name': name,
      'role': role,
    };
  }
}