import '../../models/user_model.dart';

abstract class UserDataSource {
  Future<List<UserModel>> getAll();
  Future<UserModel> getById(int id);
  Future<List<UserModel>> getByProjectId(int projectId);
  Future<void> create(UserModel model);
  Future<void> update(UserModel model);
  Future<void> delete(int id);
}

class UserMockDataSource implements UserDataSource {
  final List<UserModel> _users = [];

  @override
  Future<List<UserModel>> getAll() async {
    return List.unmodifiable(_users);
  }

  @override
  Future<UserModel> getById(int id) async {
    return _users.firstWhere(
          (u) => u.id == id,
      orElse: () => throw Exception('User not found'),
    );
  }

  @override
  Future<List<UserModel>> getByProjectId(int projectId) async {
    return _users
        .where((u) => u.projectRole == projectId.toString())
        .toList();
  }

  @override
  Future<void> create(UserModel model) async {
    _users.add(model);
  }

  @override
  Future<void> update(UserModel model) async {
    final index = _users.indexWhere((u) => u.id == model.id);

    if (index == -1) {
      throw Exception('User not found');
    }

    _users[index] = model;
  }

  @override
  Future<void> delete(int id) async {
    _users.removeWhere((u) => u.id == id);
  }
}