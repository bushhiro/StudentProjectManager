import '../../entities/project.dart';
import '../../repositories/project_repository.dart';

class GetProjectById{
  final ProjectRepository repository;

  GetProjectById(this.repository);

  Future<Project?> call(int id) async{
    final project = await repository.getById(id);

    return project;
    }
  }