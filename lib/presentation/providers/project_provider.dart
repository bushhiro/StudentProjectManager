import 'package:flutter/material.dart';
import '../../domain/entities/project.dart';
import '../../domain/entities/project_application.dart';
import '../../domain/entities/user.dart';
import '../../core/user_role.dart';

class ProjectProvider extends StatefulWidget {
  final Widget child;
  const ProjectProvider({super.key, required this.child});

  static ProjectState of(BuildContext context) {
    final state = context.findAncestorStateOfType<_ProjectProviderState>();
    assert(state != null, 'No ProjectProvider found');
    return state!.state;
  }

  @override
  State<ProjectProvider> createState() => _ProjectProviderState();
}

class _ProjectProviderState extends State<ProjectProvider> {
  final ProjectState state = ProjectState();

  @override
  Widget build(BuildContext context) => widget.child;
}

class ProjectState extends ChangeNotifier {
  String _filterStatus = 'All Projects';
  String _searchQuery = '';

  String get filterStatus => _filterStatus;
  String get searchQuery => _searchQuery;

  void setFilterStatus(String status) {
    _filterStatus = status;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  late final List<Project> _allProjects = [
    Project(
      id: 1,
      title: 'IoT Home Automation System',
      shortDescription:
          'Designing an IoT-based smart home system using Arduino and Raspberry Pi. Controls lights, temperature, and security systems...',
      fullDescription:
          'A comprehensive IoT home automation system built with Arduino and Raspberry Pi. It controls lights, temperature, and security systems through a mobile app.',
      customer: const User(id: 1, firstName: 'Prof.', lastName: 'Smith', password: '', role: UserRole.universityTeacher),
      status: 'In Progress',
      workingTeamIds: [1],
      teamMembers: [
        const User(id: 2, firstName: 'Alice', lastName: 'Johnson', password: '', role: UserRole.universityStudent),
        const User(id: 3, firstName: 'Bob', lastName: 'Martinez', password: '', role: UserRole.universityStudent),
        const User(id: 4, firstName: 'Carol', lastName: 'Lee', password: '', role: UserRole.universityStudent),
      ],
      progress: 50,
      year: 4,
      semester: 2,
      date: '2023-09-01',
      deadline: '2024-01-15',
      tags: const ['Arduino', 'Raspberry Pi', 'Python', 'IoT', 'MQTT'],
      tasks: const [
        ProjectTask(id: 1, title: 'Настройка Arduino и сенсоров', priority: TaskPriority.high, progress: 100),
        ProjectTask(id: 2, title: 'Разработка мобильного приложения', priority: TaskPriority.high, progress: 60),
        ProjectTask(id: 3, title: 'Интеграция MQTT брокера', priority: TaskPriority.medium, progress: 80),
        ProjectTask(id: 4, title: 'Тестирование системы безопасности', priority: TaskPriority.medium, progress: 20),
        ProjectTask(id: 5, title: 'Документация и деплой', priority: TaskPriority.low, progress: 0),
      ],
    ),
    Project(
      id: 2,
      title: 'E-Commerce Platform Development',
      shortDescription:
          'Building a full-stack e-commerce platform with React and Node.js backend with payment integration...',
      fullDescription:
          'Full-stack e-commerce platform featuring product listings, cart, payment gateway integration, and admin dashboard.',
      customer: const User(id: 1, firstName: 'Prof.', lastName: 'Smith', password: '', role: UserRole.universityTeacher),
      status: 'In Progress',
      workingTeamIds: [2],
      teamMembers: [
        const User(id: 5, firstName: 'David', lastName: 'Kim', password: '', role: UserRole.universityStudent),
        const User(id: 6, firstName: 'Emma', lastName: 'Brown', password: '', role: UserRole.universityStudent),
      ],
      progress: 65,
      year: 3,
      semester: 1,
      date: '2023-09-10',
      deadline: '2024-03-20',
      tags: const ['React', 'Node.js', 'MongoDB', 'TypeScript', 'Stripe'],
      tasks: const [
        ProjectTask(id: 1, title: 'Дизайн UI/UX макетов', priority: TaskPriority.high, progress: 100),
        ProjectTask(id: 2, title: 'Разработка REST API', priority: TaskPriority.high, progress: 75),
        ProjectTask(id: 3, title: 'Интеграция Stripe оплаты', priority: TaskPriority.high, progress: 50),
        ProjectTask(id: 4, title: 'Панель администратора', priority: TaskPriority.medium, progress: 30),
        ProjectTask(id: 5, title: 'Нагрузочное тестирование', priority: TaskPriority.low, progress: 0),
      ],
    ),
    Project(
      id: 3,
      title: 'Machine Learning Image Classifier',
      shortDescription:
          'Developing a CNN-based image classification system using TensorFlow for medical diagnosis assistance...',
      fullDescription:
          'CNN-based image classification system using TensorFlow, aimed at assisting doctors in identifying diseases from medical scans.',
      customer: const User(id: 1, firstName: 'Prof.', lastName: 'Smith', password: '', role: UserRole.universityTeacher),
      status: 'In Progress',
      workingTeamIds: [3],
      teamMembers: [
        const User(id: 7, firstName: 'Frank', lastName: 'Wilson', password: '', role: UserRole.universityStudent),
        const User(id: 8, firstName: 'Grace', lastName: 'Tanaka', password: '', role: UserRole.universityStudent),
        const User(id: 9, firstName: 'Hank', lastName: 'Nguyen', password: '', role: UserRole.universityStudent),
        const User(id: 10, firstName: 'Ivy', lastName: 'Patel', password: '', role: UserRole.universityStudent),
      ],
      progress: 40,
      year: 3,
      semester: 1,
      date: '2023-09-15',
      deadline: '2024-04-10',
      tags: const ['Python', 'TensorFlow', 'CNN', 'OpenCV', 'Keras'],
      tasks: const [
        ProjectTask(id: 1, title: 'Сбор и разметка датасета', priority: TaskPriority.high, progress: 100),
        ProjectTask(id: 2, title: 'Обучение базовой CNN модели', priority: TaskPriority.high, progress: 60),
        ProjectTask(id: 3, title: 'Оптимизация гиперпараметров', priority: TaskPriority.medium, progress: 15),
        ProjectTask(id: 4, title: 'Разработка API для инференса', priority: TaskPriority.medium, progress: 0),
        ProjectTask(id: 5, title: 'Интеграция с медицинской системой', priority: TaskPriority.low, progress: 0),
      ],
    ),
    Project(
      id: 4,
      title: 'Database Management System for Hospital',
      shortDescription:
          'Designing a comprehensive DBMS for patient records, appointments, and billing management...',
      fullDescription:
          'Hospital DBMS handling patient records, appointment scheduling, staff management, and billing with role-based access control.',
      customer: const User(id: 1, firstName: 'Prof.', lastName: 'Smith', password: '', role: UserRole.universityTeacher),
      status: 'In Progress',
      workingTeamIds: [4],
      teamMembers: [
        const User(id: 11, firstName: 'Jack', lastName: 'Chen', password: '', role: UserRole.universityStudent),
        const User(id: 12, firstName: 'Karen', lastName: 'Osei', password: '', role: UserRole.universityStudent),
      ],
      progress: 75,
      year: 3,
      semester: 1,
      date: '2023-10-01',
      deadline: '2024-02-28',
      tags: const ['PostgreSQL', 'Java', 'Spring', 'SQL', 'Docker'],
      tasks: const [
        ProjectTask(id: 1, title: 'Проектирование схемы БД', priority: TaskPriority.high, progress: 100),
        ProjectTask(id: 2, title: 'Модуль управления пациентами', priority: TaskPriority.high, progress: 100),
        ProjectTask(id: 3, title: 'Модуль записи на приём', priority: TaskPriority.high, progress: 80),
        ProjectTask(id: 4, title: 'Система биллинга', priority: TaskPriority.medium, progress: 60),
        ProjectTask(id: 5, title: 'Роль-ориентированный доступ', priority: TaskPriority.medium, progress: 40),
        ProjectTask(id: 6, title: 'Докеризация и деплой', priority: TaskPriority.low, progress: 10),
      ],
    ),
    Project(
      id: 5,
      title: 'Mobile Banking Application',
      shortDescription:
          'Creating a secure mobile banking app with biometric authentication, transfers, and analytics...',
      fullDescription:
          'Secure Flutter mobile banking app with biometric login, fund transfers, transaction history, and spending analytics.',
      customer: const User(id: 1, firstName: 'Prof.', lastName: 'Smith', password: '', role: UserRole.universityTeacher),
      status: 'In Progress',
      workingTeamIds: [5],
      teamMembers: [
        const User(id: 13, firstName: 'Leo', lastName: 'Andrade', password: '', role: UserRole.universityStudent),
        const User(id: 14, firstName: 'Mia', lastName: 'Torres', password: '', role: UserRole.universityStudent),
        const User(id: 15, firstName: 'Noah', lastName: 'Bakshi', password: '', role: UserRole.universityStudent),
      ],
      progress: 30,
      year: 3,
      semester: 2,
      date: '2024-01-15',
      deadline: '2024-05-15',
      tags: const ['Flutter', 'Dart', 'Firebase', 'REST API'],
    ),
    Project(
      id: 6,
      title: 'Blockchain Voting System',
      shortDescription:
          'Implementing a decentralized voting system using Ethereum smart contracts for secure elections...',
      fullDescription:
          'Decentralized voting platform built on Ethereum using Solidity smart contracts, ensuring transparent and tamper-proof election results.',
      customer: const User(id: 1, firstName: 'Prof.', lastName: 'Smith', password: '', role: UserRole.universityTeacher),
      status: 'In Progress',
      workingTeamIds: [6],
      teamMembers: [
        const User(id: 16, firstName: 'Omar', lastName: 'Hassan', password: '', role: UserRole.universityStudent),
        const User(id: 17, firstName: 'Priya', lastName: 'Sharma', password: '', role: UserRole.universityStudent),
      ],
      progress: 55,
      year: 3,
      semester: 2,
      date: '2024-01-20',
      deadline: '2024-06-01',
      tags: const ['Solidity', 'Ethereum', 'Web3.js', 'Hardhat'],
    ),
    Project(
      id: 7,
      title: 'AI Chatbot Customer Service',
      shortDescription:
          'Developing an NLP-powered chatbot using BERT for automated customer support in e-commerce...',
      fullDescription:
          'BERT-based NLP chatbot for e-commerce customer support, capable of handling returns, queries, and order tracking automatically.',
      customer: const User(id: 1, firstName: 'Prof.', lastName: 'Smith', password: '', role: UserRole.universityTeacher),
      status: 'In Progress',
      workingTeamIds: [7],
      teamMembers: [
        const User(id: 18, firstName: 'Quinn', lastName: 'Rivera', password: '', role: UserRole.universityStudent),
      ],
      progress: 80,
      year: 2,
      semester: 1,
      date: '2023-08-20',
      deadline: '2024-03-01',
      tags: const ['Python', 'BERT', 'NLP', 'FastAPI', 'Redis'],
    ),
    Project(
      id: 8,
      title: 'Cloud Infrastructure Automation',
      shortDescription:
          'Building DevOps pipeline with Terraform and Kubernetes for automated cloud infrastructure...',
      fullDescription:
          'DevOps automation pipeline using Terraform for infrastructure as code and Kubernetes for container orchestration on AWS.',
      customer: const User(id: 1, firstName: 'Prof.', lastName: 'Smith', password: '', role: UserRole.universityTeacher),
      status: 'In Progress',
      workingTeamIds: [8],
      teamMembers: [
        const User(id: 19, firstName: 'Rachel', lastName: 'Gomez', password: '', role: UserRole.universityStudent),
        const User(id: 20, firstName: 'Sam', lastName: 'Park', password: '', role: UserRole.universityStudent),
      ],
      progress: 60,
      year: 2,
      semester: 1,
      date: '2023-08-25',
      deadline: '2024-04-20',
      tags: const ['Terraform', 'Kubernetes', 'AWS', 'Docker', 'CI/CD'],
    ),
    Project(
      id: 9,
      title: 'Augmented Reality Campus Navigation',
      shortDescription:
          'Creating an AR-based navigation app for university campus using ARCore and computer vision...',
      fullDescription:
          'AR mobile app for navigating university campus with real-time directions, building info overlays, and event markers using ARCore.',
      customer: const User(id: 1, firstName: 'Prof.', lastName: 'Smith', password: '', role: UserRole.universityTeacher),
      status: 'Completed',
      workingTeamIds: [9],
      teamMembers: [
        const User(id: 21, firstName: 'Tina', lastName: 'Morales', password: '', role: UserRole.universityStudent),
        const User(id: 22, firstName: 'Umar', lastName: 'Farouk', password: '', role: UserRole.universityStudent),
        const User(id: 23, firstName: 'Vera', lastName: 'Ivanova', password: '', role: UserRole.universityStudent),
      ],
      progress: 100,
      year: 2,
      semester: 2,
      date: '2023-02-10',
      deadline: '2023-12-01',
      tags: const ['ARCore', 'Unity', 'C#', 'OpenCV', 'GPS'],
    ),
    Project(
      id: 10,
      title: 'Cybersecurity Threat Detection',
      shortDescription:
          'Designing a machine learning-based intrusion detection system for network security monitoring...',
      fullDescription:
          'ML-based intrusion detection system that monitors network traffic and flags anomalies in real time using supervised learning models.',
      customer: const User(id: 1, firstName: 'Prof.', lastName: 'Smith', password: '', role: UserRole.universityTeacher),
      status: 'Completed',
      workingTeamIds: [10],
      teamMembers: [
        const User(id: 24, firstName: 'Will', lastName: 'Santos', password: '', role: UserRole.universityStudent),
        const User(id: 25, firstName: 'Xena', lastName: 'Okafor', password: '', role: UserRole.universityStudent),
      ],
      progress: 100,
      year: 1,
      semester: 1,
      date: '2022-09-05',
      deadline: '2023-06-15',
      tags: const ['Python', 'Scikit-learn', 'Wireshark', 'ML', 'Linux'],
    ),
  ];

  List<Project> get allProjects => _allProjects;

  List<Project> get filteredProjects {
    return _allProjects.where((p) {
      final matchesStatus = _filterStatus == 'All Projects' ||
          (_filterStatus == 'Work in Progress' && p.status == 'In Progress') ||
          (_filterStatus == 'Completed' && p.status == 'Completed') ||
          (_filterStatus == 'Planned' && p.status == 'Planned');
      final matchesSearch = _searchQuery.isEmpty ||
          p.title.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesStatus && matchesSearch;
    }).toList();
  }

  int get totalProjects => _allProjects.length;
  int get inProgressCount =>
      _allProjects.where((p) => p.status == 'In Progress').length;
  int get completedCount =>
      _allProjects.where((p) => p.status == 'Completed').length;
  double get avgProgress {
    if (_allProjects.isEmpty) return 0;
    final total = _allProjects.fold(0, (sum, p) => sum + (p.progress ?? 0));
    return total / _allProjects.length;
  }

  void addProject(Project project) {
    _allProjects.add(project);
    notifyListeners();
  }

  // ── Заявки на проекты ───────────────────────────────────────────────────

  final List<ProjectApplication> _applications = [];

  List<ProjectApplication> get applications =>
      List.unmodifiable(_applications);

  int get pendingApplicationsCount => _applications.length;

  void submitApplication(ProjectApplication application) {
    _applications.add(application);
    notifyListeners();
  }

  /// Опубликовать заявку — конвертируем в полноценный проект
  void approveApplication(ProjectApplication app) {
    final statusStr = app.projectStatus == ApplicationProjectStatus.completed
        ? 'Completed'
        : app.projectStatus == ApplicationProjectStatus.wip
            ? 'In Progress'
            : 'Planned';

    final semesterCount = app.duration == ProjectDuration.oneSemester
        ? 1
        : app.duration == ProjectDuration.twoSemesters
            ? 2
            : 3;

    final newProject = Project(
      id: DateTime.now().millisecondsSinceEpoch,
      title: app.title,
      shortDescription: app.description.length > 120
          ? '${app.description.substring(0, 120)}...'
          : app.description,
      fullDescription: app.description,
      customer: User(
        id: DateTime.now().millisecondsSinceEpoch,
        firstName: app.initiator.split(' ').first,
        lastName: app.initiator.split(' ').length > 1
            ? app.initiator.split(' ').last
            : '',
        password: '',
        role: UserRole.projectCustomer,
      ),
      status: statusStr,
      workingTeamIds: [],
      teamMembers: [],
      tags: app.tags,
      progress: app.projectStatus == ApplicationProjectStatus.completed
          ? 100
          : app.projectStatus == ApplicationProjectStatus.wip
              ? 50
              : 0,
      date: DateTime.now().toIso8601String().split('T').first,
      year: 1,
      semester: semesterCount > 2 ? 2 : semesterCount,
      deadline: DateTime.now()
          .add(Duration(days: 30 * semesterCount * 6))
          .toIso8601String()
          .split('T')
          .first,
    );

    _allProjects.add(newProject);
    _applications.remove(app);
    notifyListeners();
  }

  /// Отклонить заявку — просто удаляем
  void rejectApplication(ProjectApplication app) {
    _applications.remove(app);
    notifyListeners();
  }
}
