import '../../entities/team.dart';
import '../../repositories/team_repository.dart';

class GetTeamsByProjectId {
  final TeamRepository repository;

  GetTeamsByProjectId(this.repository);

  Future<List<Team>> call(int projectId) {
    return repository.getByProjectId(projectId);
  }
}