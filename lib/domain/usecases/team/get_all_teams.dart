import '../../entities/team.dart';
import '../../repositories/team_repository.dart';

class GetAllTeams {
  final TeamRepository repository;

  GetAllTeams(this.repository);

  Future<List<Team>> call() {
    return repository.getAll();
  }
}