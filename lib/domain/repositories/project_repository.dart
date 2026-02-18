import '../entities/project.dart';

abstract class ProjectRepository{
  Future<List<Project>> getAll();
  Future<Project> getById(int id);
  Future<List<Project>> getByTeamId(int teamId);
  Future<List<Project>> getByUserId(int customerId);

  Future<void> create(Project project);
  Future<void> update(Project project);
  Future<void> delete(int id);
}
