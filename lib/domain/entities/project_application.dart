/// Длительность проекта
enum ProjectDuration {
  oneSemester,    // 1 семестр
  twoSemesters,   // 2 семестра
  moreThanTwo,    // более двух семестров
}

extension ProjectDurationLabel on ProjectDuration {
  String get label {
    switch (this) {
      case ProjectDuration.oneSemester:
        return '1 семестр';
      case ProjectDuration.twoSemesters:
        return '2 семестра';
      case ProjectDuration.moreThanTwo:
        return 'Более 2 семестров';
    }
  }
}

/// Статус проекта в заявке
enum ApplicationProjectStatus {
  notStarted,  // Не начат
  wip,         // WIP
  completed,   // Завершён
}

extension ApplicationProjectStatusLabel on ApplicationProjectStatus {
  String get label {
    switch (this) {
      case ApplicationProjectStatus.notStarted:
        return 'Не начат';
      case ApplicationProjectStatus.wip:
        return 'WIP';
      case ApplicationProjectStatus.completed:
        return 'Завершён';
    }
  }
}

/// Заявка на создание проекта
class ProjectApplication {
  final int id;
  final String title;
  final String description;
  final String initiator;        // инициатор проекта
  final int memberCount;         // количество участников
  final ProjectDuration duration;
  final ApplicationProjectStatus projectStatus;
  final DateTime submittedAt;
  final List<String> tags;       // теги стека технологий

  const ProjectApplication({
    required this.id,
    required this.title,
    required this.description,
    required this.initiator,
    required this.memberCount,
    required this.duration,
    required this.projectStatus,
    required this.submittedAt,
    this.tags = const [],
  });
}
