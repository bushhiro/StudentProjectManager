import '../../models/team_model.dart';

abstract class TeamDataSource {
  Future<List<TeamModel>> getAll();
  Future<TeamModel> getById(int id);
  Future<List<TeamModel>> getByProjectId(int projectId);
  Future<void> create(TeamModel model);
  Future<void> update(TeamModel model);
  Future<void> delete(int id);
}

class TeamMockDataSource implements TeamDataSource {
  final List<TeamModel> _teams = [];

  @override
  Future<List<TeamModel>> getAll() async {
    return List.unmodifiable(_teams);
  }

  @override
  Future<TeamModel> getById(int id) async {
    return _teams.firstWhere(
          (t) => t.id == id,
      orElse: () => throw Exception('Team not found'),
    );
  }

  @override
  Future<List<TeamModel>> getByProjectId(int projectId) async {
    return _teams
        .where((t) => t.projectIds.contains(projectId))
        .toList();
  }

  @override
  Future<void> create(TeamModel model) async {
    _teams.add(model);
  }

  @override
  Future<void> update(TeamModel model) async {
    final index = _teams.indexWhere((t) => t.id == model.id);

    if (index == -1) {
      throw Exception('Team not found');
    }

    _teams[index] = model;
  }

  @override
  Future<void> delete(int id) async {
    _teams.removeWhere((t) => t.id == id);
  }
}
