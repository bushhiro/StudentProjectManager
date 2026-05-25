import '../../entities/team.dart';
import '../../repositories/team_repository.dart';

class GetTeamById {
  final TeamRepository repository;

  GetTeamById(this.repository);

  Future<Team> call(int id) {
    return repository.getById(id);
  }
}