import 'package:flutter/material.dart';
import '../providers/project_provider.dart';
import '../widgets/stat_card.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/filter_bar.dart';
import '../widgets/year_section.dart';
import '../widgets/new_project_dialog.dart';
import '../pages/applications_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = ProjectProvider.of(context);

    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final projects = state.filteredProjects;

        return Scaffold(
          backgroundColor: const Color(0xFFF8F9FA),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A2E),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.school,
                            color: Colors.white, size: 26),
                      ),
                      const SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Project Manager',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1A1A2E),
                              letterSpacing: -0.5,
                            ),
                          ),
                          Text(
                            'Track all your university projects in one place',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      // Кнопка "Заявки" с бейджем
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    ApplicationsPage(state: state),
                              ),
                            ),
                            icon: const Icon(Icons.assignment_outlined,
                                size: 17),
                            label: const Text('Заявки'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFF1A1A2E),
                              side: const BorderSide(
                                  color: Color(0xFFE5E7EB)),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              textStyle: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14),
                            ),
                          ),
                          if (state.pendingApplicationsCount > 0)
                            Positioned(
                              top: -6,
                              right: -6,
                              child: Container(
                                width: 20,
                                height: 20,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFEF4444),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    '${state.pendingApplicationsCount}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton.icon(
                        onPressed: () => showDialog(
                          context: context,
                          builder: (_) => NewProjectDialog(state: state),
                        ),
                        icon: const Icon(Icons.add, size: 18),
                        label: const Text('New Project'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1A1A2E),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
                          textStyle: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Stats
                  Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          value: '${state.totalProjects}',
                          label: 'Total Projects',
                          color: const Color(0xFFEFF6FF),
                          valueColor: const Color(0xFF1D4ED8),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: StatCard(
                          value: '${state.inProgressCount}',
                          label: 'In Progress',
                          color: const Color(0xFFFFFBEB),
                          valueColor: const Color(0xFFD97706),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: StatCard(
                          value: '${state.completedCount}',
                          label: 'Completed',
                          color: const Color(0xFFF0FDF4),
                          valueColor: const Color(0xFF16A34A),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: StatCard(
                          value: '${state.avgProgress.round()}%',
                          label: 'Avg Progress',
                          color: const Color(0xFFFAF5FF),
                          valueColor: const Color(0xFF7C3AED),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Search
                  Row(
                    children: [
                      Expanded(child: SearchBarWidget(state: state)),
                    ],
                  ),

                  const SizedBox(height: 16),

                  FilterBar(state: state),

                  const SizedBox(height: 20),

                  // Project list
                  Expanded(
                    child: projects.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.folder_open,
                                    size: 56, color: Colors.grey[300]),
                                const SizedBox(height: 12),
                                Text(
                                  'No projects found',
                                  style: TextStyle(
                                      color: Colors.grey[400], fontSize: 16),
                                ),
                              ],
                            ),
                          )
                        : ListView(
                            children: [
                              ProjectsGrid(projects: projects),
                            ],
                          ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
