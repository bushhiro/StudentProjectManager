import '../../entities/project.dart';
import '../../repositories/project_repository.dart';

class GetAllProjects {
  final ProjectRepository repository;

  GetAllProjects(this.repository);

  Future<List<Project>> call() async {
    final projects = await repository.getAll();

    if (projects.isEmpty) {
      return [];
    }

    return projects;
  }
}