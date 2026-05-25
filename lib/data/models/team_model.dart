import '../../domain/entities/team.dart';
import 'user_model.dart';

class TeamModel extends Team {
  const TeamModel({
    required super.id,
    required super.name,
    required super.teamMembers,
    required super.projectIds,
    super.links,
  });

  /// ---------- FROM JSON ----------
  factory TeamModel.fromJson(Map<String, dynamic> json) {
    return TeamModel(
      id: json['id'],
      name: json['name'],
      links: json['links'],
      projectIds: json['project_ids'] != null
          ? List<int>.from(json['project_ids'])
          : [],
      teamMembers: json['team_members'] != null
          ? (json['team_members'] as List)
          .map((e) => UserModel.fromJson(e).toEntity())
          .toList()
          : [],
    );
  }

  /// ---------- TO JSON ----------
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'links': links,
      'project_ids': projectIds,
      'team_member_ids': teamMembers.map((e) => e.id).toList(),
    };
  }

  /// ---------- FROM ENTITY ----------
  factory TeamModel.fromEntity(Team entity) {
    return TeamModel(
      id: entity.id,
      name: entity.name,
      teamMembers: entity.teamMembers,
      projectIds: entity.projectIds,
      links: entity.links,
    );
  }

  /// ---------- TO ENTITY ----------
  Team toEntity() {
    return Team(
      id: id,
      name: name,
      teamMembers: teamMembers,
      projectIds: projectIds,
      links: links,
    );
  }
}