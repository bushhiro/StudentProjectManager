import '../../repositories/user_repository.dart';
import '../../entities/user.dart';

class GetUserById{
  final UserRepository repository;

  GetUserById(this.repository);

  Future<User> call(int id) {
    return repository.getById(id);
  }
}