import '../../domain/entities/project.dart';
import 'user_model.dart';

class ProjectModel extends Project {
  const ProjectModel({
    required super.id,
    required super.title,
    required super.fullDescription,
    required super.customer,
    required super.status,
    required super.workingTeamIds,
    super.shortDescription,
    super.date,
    super.deadline,
    super.teamMembers,
    super.progress,
    super.year,
    super.semester,
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json['id'],
      title: json['title'],
      fullDescription: json['full_description'],
      status: json['status'],
      customer: UserModel.fromJson(json['customer']).toEntity(),
      workingTeamIds: (json['working_team_ids'] as List<dynamic>?)
          ?.map((e) => e as int)
          .toList() ??
          [],
      shortDescription: json['short_description'],
      date: json['date'],
      deadline: json['deadline'],
      progress: json['progress'],
      year: json['year'],
      semester: json['semester'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'full_description': fullDescription,
      'status': status,
      'customer_id': customer.id,
      'working_team_ids': workingTeamIds,
      'short_description': shortDescription,
      'date': date,
      'deadline': deadline,
      'progress': progress,
      'year': year,
      'semester': semester,
    };
  }

  factory ProjectModel.fromEntity(Project entity) {
    return ProjectModel(
      id: entity.id,
      title: entity.title,
      workingTeamIds: entity.workingTeamIds,
      fullDescription: entity.fullDescription,
      customer: UserModel.fromEntity(entity.customer),
      status: entity.status,
      shortDescription: entity.shortDescription,
      date: entity.date,
      deadline: entity.deadline,
    );
  }

  Project toEntity() {
    return Project(
      id: id,
      title: title,
      workingTeamIds: workingTeamIds,
      fullDescription: fullDescription,
      customer: UserModel.fromEntity(customer),
      status: status,
      shortDescription: shortDescription,
    );
  }

}
