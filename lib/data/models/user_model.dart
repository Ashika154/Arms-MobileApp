class UserModel{
  final String id;
  final String name;
  final String username;
  final String role; // APCCF, Circle, Division
  final String? token;

  UserModel({
    required this.id,
    required this.name,
    required this.username,
    required this.role,
    this.token,
  });
}