import '../../entities/team.dart';
import '../../repositories/team_repository.dart';

class CreateTeam {
  final TeamRepository repository;

  CreateTeam(this.repository);

  Future<void> call(Team team) async {
    if (team.name.trim().isEmpty) {
      throw Exception('Team name cannot be empty');
    }

    if (team.teamMembers.isEmpty) {
      throw Exception('Team must contain at least one member');
    }

    await repository.create(team);
  }
}