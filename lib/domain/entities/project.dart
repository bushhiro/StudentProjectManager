import 'user.dart';

// ── Задачи ────────────────────────────────────────────────────────────────────

enum TaskPriority { high, medium, low }

extension TaskPriorityLabel on TaskPriority {
  String get label {
    switch (this) {
      case TaskPriority.high:   return 'Высокий';
      case TaskPriority.medium: return 'Средний';
      case TaskPriority.low:    return 'Низкий';
    }
  }
}

class ProjectTask {
  final int id;
  final String title;
  final TaskPriority priority;
  final int progress;

  const ProjectTask({
    required this.id,
    required this.title,
    required this.priority,
    required this.progress,
  });
}

// ── Проект ────────────────────────────────────────────────────────────────────

class Project {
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
  final List<String> tags;
  final List<ProjectTask> tasks;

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
    this.tags = const [],
    this.tasks = const [],
  });
}
