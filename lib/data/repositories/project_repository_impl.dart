import '../../domain/entities/project.dart';
import '../../domain/repositories/project_repository.dart';
import '../../domain/repositories/team_repository.dart';
import '../datasources/mock/project_mock_datasource.dart';
import '../models/project_model.dart';



class ProjectRepositoryImpl implements ProjectRepository {
  final ProjectDataSource dataSource;
  final TeamRepository teamRepository;

  ProjectRepositoryImpl(
      this.dataSource,
      this.teamRepository,
      );

  @override
  Future<List<Project>> getAll() async {
    final models = await dataSource.getAll();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<Project> getById(int id) async {
    final model = await dataSource.getById(id);
    return model.toEntity();
  }

  @override
  Future<List<Project>> getProjectsByTeamId(int teamId) async {
    final models = await dataSource.getAll();

    final filtered = models.where(
          (m) => m.workingTeamIds.contains(teamId),
    );

    return filtered.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<Project>> getProjectsByUserId(int userId) async {
    final teams = await teamRepository.getAll();

    final userTeams = teams.where(
          (team) => team.teamMembers.any((u) => u.id == userId),
    );

    final projectIds = userTeams
        .expand((team) => team.projectIds)
        .toSet();

    final projects = await getAll();

    return projects
        .where((project) => projectIds.contains(project.id))
        .toList();
  }

  @override
  Future<void> create(Project project) async {
    final model = ProjectModel.fromEntity(project);
    await dataSource.create(model);
  }

  @override
  Future<void> update(Project project) async {
    final model = ProjectModel.fromEntity(project);
    await dataSource.update(model);
  }

  @override
  Future<void> delete(int id) async {
    await dataSource.delete(id);
  }
}


//check