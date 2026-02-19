import '../../entities/project.dart';
import '../../repositories/project_repository.dart';

class GetProjectsByTeamId{
  final ProjectRepository repository;

  GetProjectsByTeamId(this.repository);

  Future<List<Project>> call(int teamId) async{
    final projects = await repository.getProjectsByTeamId(teamId);

    if (projects.isEmpty) {
      return [];
    }

    return projects;
  }
}