import '../../models/project_model.dart';

abstract class ProjectDataSource {
  Future<List<ProjectModel>> getAll();
  Future<ProjectModel> getById(int id);
  Future<void> create(ProjectModel model);
  Future<void> update(ProjectModel model);
  Future<void> delete(int id);
}

class ProjectMockDataSource implements ProjectDataSource {
  final List<ProjectModel> _projects = [];

  @override
  Future<List<ProjectModel>> getAll() async {
    return List.unmodifiable(_projects);
  }

  @override
  Future<ProjectModel> getById(int id) async {
    return _projects.firstWhere(
          (p) => p.id == id,
      orElse: () => throw Exception('Project not found'),
    );
  }

  @override
  Future<void> create(ProjectModel model) async {
    _projects.add(model);
  }

  @override
  Future<void> update(ProjectModel model) async {
    final index = _projects.indexWhere((p) => p.id == model.id);

    if (index == -1) {
      throw Exception('Project not found');
    }

    _projects[index] = model;
  }

  @override
  Future<void> delete(int id) async {
    _projects.removeWhere((p) => p.id == id);
  }
}