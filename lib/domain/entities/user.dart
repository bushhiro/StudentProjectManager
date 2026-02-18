import '../../core/user_role.dart';

class User{
  final int id;
  final String firstName;
  final String lastName;
  final String? middleName;
  final String? email;
  final String? phoneNumber;
  final String? projectRole;
  final String password;
  final UserRole role;


  const User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.password,
    required this.role,
    this.middleName,
    this.email,
    this.phoneNumber,
    this.projectRole,
});
}

