import '../../repositories/team_repository.dart';

class DeleteTeam {
  final TeamRepository repository;

  DeleteTeam(this.repository);

  Future<void> call(int id) async {
    await repository.getById(id);
    await repository.delete(id);
  }
}