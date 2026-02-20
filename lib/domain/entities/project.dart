import 'user.dart';

class Project{
  final int id;
  final String title;
  final String? shortDescription;
  final String fullDescription;
  final String? date;
  final String? deadline;
  final List<int> workingTeamIds;
  final User customer;
  final List<User>? teamMembers;
  final String status;
  final int? progress;
  final int? year;
  final int? semester;

  const Project({
    required this.id,
    required this.title,
    required this.fullDescription,
    required this.customer,
    required this.status,
    required this.workingTeamIds,
    this.teamMembers,
    this.shortDescription,
    this.date,
    this.deadline,
    this.progress,
    this.year,
    this.semester,
});
}