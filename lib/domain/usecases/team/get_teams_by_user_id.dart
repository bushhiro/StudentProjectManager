import '../../entities/team.dart';
import '../../repositories/team_repository.dart';

class GetTeamsByUserId {
  final TeamRepository repository;

  GetTeamsByUserId(this.repository);

  Future<List<Team>> call(int userId) {
    return repository.getByUserId(userId);
  }
}