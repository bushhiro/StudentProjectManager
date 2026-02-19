import '../../entities/team.dart';
import '../../repositories/team_repository.dart';

class UpdateTeam {
  final TeamRepository repository;

  UpdateTeam(this.repository);

  Future<void> call(Team team) async {
    await repository.getById(team.id);

    if (team.name.trim().isEmpty) {
      throw Exception('Team name cannot be empty');
    }

    await repository.update(team);
  }
}