import '../../core/user_role.dart';
import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.password,
    required super.role,
    super.middleName,
    super.email,
    super.phoneNumber,
    super.projectRole,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      password: json['password'],
      role: UserRole.values.firstWhere(
            (e) => e.name == json['role'],
      ),
      middleName: json['middle_name'],
      email: json['email'],
      phoneNumber: json['phone'],
      projectRole: json['project_role'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'password': password,
      'role': role.name,
      'middle_name': middleName,
      'email': email,
      'phone': phoneNumber,
      'project_role': projectRole,
    };
  }

  factory UserModel.fromEntity(User entity) {
    return UserModel(
      id: entity.id,
      firstName: entity.firstName,
      lastName: entity.lastName,
      password: entity.password,
      role: entity.role,
      middleName: entity.middleName,
      email: entity.email,
      phoneNumber: entity.phoneNumber,
      projectRole: entity.projectRole,
    );
  }

  User toEntity() {
    return User(
      id: id,
      firstName: firstName,
      lastName: lastName,
      password: password,
      role: role,
      middleName: middleName,
      email: email,
      phoneNumber: phoneNumber,
      projectRole: projectRole,
    );
  }
}