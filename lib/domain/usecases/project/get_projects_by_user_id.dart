import '../../entities/project.dart';
import '../../repositories/project_repository.dart';

class GetProjectsByUserId{
  final ProjectRepository repository;

  GetProjectsByUserId(this.repository);

  Future<List<Project>> call(int userId) async{
    final projects = await repository.getProjectsByUserId(userId);

    if (projects.isEmpty) {
      return [];
    }

    return projects;
  }
}