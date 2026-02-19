import '../../entities/project.dart';
import '../../repositories/project_repository.dart';

class CreateProject {
  final ProjectRepository repository;

  CreateProject(this.repository);

  Future<void> call(Project project) async {
    if (project.title.trim().isEmpty) {
      throw Exception('Project title cannot be empty');
    }

    await repository.create(project);
  }
}