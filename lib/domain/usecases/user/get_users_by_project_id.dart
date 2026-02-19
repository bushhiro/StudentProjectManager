import '../../entities/user.dart';
import '../../repositories/user_repository.dart';

class GetUsersByProjectId{
  final UserRepository repository;

  GetUsersByProjectId(this.repository);

  Future<List<User>> call(int projectId) {
    return repository.getByProjectId(projectId);
  }
}