import '../entities/team.dart';

abstract class TeamRepository{
  Future<List<Team>> getAll();
  Future<Team> getById(int id);
  Future<List<Team>> getByProjectId(int projectId);
  Future<List<Team>> getByUserId(int userId);

  Future<void> create(Team team);
  Future<void> update(Team team);
  Future<void> delete(int id);
}
