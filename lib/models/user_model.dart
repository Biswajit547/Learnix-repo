class UserModel {
  final String uid;
  final String name;
  final String email;
  final String role; // "student" or "teacher"

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.role,
  });
}
