import '../../repositories/project_repository.dart';

class DeleteProject {
  final ProjectRepository repository;

  DeleteProject(this.repository);

  Future<void> call(int id) async {
    final existing = await repository.getById(id);

    if (existing.status == 'Completed') {
      throw Exception('Active project cannot be deleted');
    }

    await repository.delete(id);
  }
}