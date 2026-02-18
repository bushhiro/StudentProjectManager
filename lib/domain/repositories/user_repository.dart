import '../entities/user.dart';

abstract class UserRepository{
  Future<List<User>> getAll();
  Future<User> getById(int id);
  Future<List<User>> getByProjectId(int projectId);

  Future<void> create(User user);
  Future<void> update(User user);
  Future<void> delete(int id);

}