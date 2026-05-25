import 'package:flutter/material.dart';
import '../../domain/entities/project.dart';
import 'tasks_page.dart';

class ProjectDetailPage extends StatelessWidget {
  final Project project;
  const ProjectDetailPage({super.key, required this.project});

  Color get _statusColor {
    switch (project.status) {
      case 'Completed':  return const Color(0xFF16A34A);
      case 'In Progress': return const Color(0xFF2563EB);
      case 'Planned':    return const Color(0xFF7C3AED);
      default:           return Colors.grey;
    }
  }

  Color get _statusBg {
    switch (project.status) {
      case 'Completed':  return const Color(0xFFDCFCE7);
      case 'In Progress': return const Color(0xFFDBEAFE);
      case 'Planned':    return const Color(0xFFF5F3FF);
      default:           return Colors.grey.shade200;
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = project;
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1A1A2E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Project Details',
          style: TextStyle(
            color: Color(0xFF1A1A2E),
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: const Color(0xFFE5E7EB)),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Главная карточка ──────────────────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          p.title,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111827),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: _statusBg,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          p.status,
                          style: TextStyle(
                            color: _statusColor,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    p.fullDescription,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Progress
                  Row(
                    children: [
                      const Text('Прогресс',
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF374151))),
                      const Spacer(),
                      Text(
                        '${p.progress ?? 0}%',
                        style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1A2E),
                            fontSize: 15),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: (p.progress ?? 0) / 100,
                      backgroundColor: const Color(0xFFE5E7EB),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        p.status == 'Completed'
                            ? const Color(0xFF16A34A)
                            : const Color(0xFF1A1A2E),
                      ),
                      minHeight: 8,
                    ),
                  ),
                  // Теги
                  if (p.tags.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: p.tags
                          .map((t) => Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF3F4F6),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(t,
                                    style: const TextStyle(
                                        fontSize: 12.5,
                                        color: Color(0xFF374151),
                                        fontWeight: FontWeight.w500)),
                              ))
                          .toList(),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ── Инфо тайлы (без Academic Period) ──────────────────────────
            Row(
              children: [
                _InfoTile(
                  icon: Icons.group_outlined,
                  label: 'Участников',
                  value: '${p.teamMembers?.length ?? 0} чел.',
                ),
                if (p.deadline != null) ...[
                  const SizedBox(width: 12),
                  _InfoTile(
                    icon: Icons.access_time_outlined,
                    label: 'Дедлайн',
                    value: p.deadline!,
                  ),
                ],
              ],
            ),

            const SizedBox(height: 16),

            // ── Карточка задач (превью + переход) ─────────────────────────
            _TasksPreviewCard(project: p),

            const SizedBox(height: 16),

            // ── Участники команды ──────────────────────────────────────────
            if (p.teamMembers != null && p.teamMembers!.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Команда',
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF111827)),
                    ),
                    const SizedBox(height: 14),
                    ...p.teamMembers!.map((user) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 18,
                                backgroundColor: const Color(0xFF1A1A2E),
                                child: Text(
                                  user.firstName[0],
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                '${user.firstName} ${user.lastName}',
                                style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF374151)),
                              ),
                            ],
                          ),
                        )),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ── Карточка превью задач ─────────────────────────────────────────────────────

class _TasksPreviewCard extends StatelessWidget {
  final Project project;
  const _TasksPreviewCard({required this.project});

  Color _dotColor(TaskPriority p) {
    switch (p) {
      case TaskPriority.high:   return const Color(0xFFEF4444);
      case TaskPriority.medium: return const Color(0xFFD97706);
      case TaskPriority.low:    return const Color(0xFF16A34A);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tasks = project.tasks;
    final preview = tasks.take(3).toList();
    final done = tasks.where((t) => t.progress == 100).length;

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => TasksPage(project: project)),
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Заголовок с chevron
            Row(
              children: [
                const Icon(Icons.checklist_rounded,
                    size: 18, color: Color(0xFF1A1A2E)),
                const SizedBox(width: 8),
                const Text(
                  'Задачи',
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF111827)),
                ),
                const Spacer(),
                if (tasks.isNotEmpty)
                  Text(
                    '$done / ${tasks.length}',
                    style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF6B7280),
                        fontWeight: FontWeight.w500),
                  ),
                const SizedBox(width: 6),
                const Icon(Icons.chevron_right,
                    size: 20, color: Color(0xFF9CA3AF)),
              ],
            ),

            if (tasks.isEmpty) ...[
              const SizedBox(height: 12),
              Text(
                'Задачи не добавлены',
                style: TextStyle(fontSize: 13.5, color: Colors.grey[400]),
              ),
            ] else ...[
              const SizedBox(height: 14),
              // Dot-лист превью
              ...preview.map((task) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        // Цветная точка по приоритету
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: _dotColor(task.priority),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 10),
                        // Название задачи
                        Expanded(
                          child: Text(
                            task.title,
                            style: const TextStyle(
                              fontSize: 13.5,
                              color: Color(0xFF374151),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 10),
                        // % выполнения
                        Text(
                          '${task.progress}%',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: task.progress == 100
                                ? const Color(0xFF16A34A)
                                : const Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                  )),
              // Если задач больше 3 — показываем сколько ещё
              if (tasks.length > 3)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    'Ещё ${tasks.length - 3} задач...',
                    style: const TextStyle(
                        fontSize: 12.5, color: Color(0xFF9CA3AF)),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

// ── Инфо тайл ────────────────────────────────────────────────────────────────

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: const Color(0xFF6B7280)),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: const TextStyle(
                          fontSize: 11.5, color: Color(0xFF9CA3AF))),
                  const SizedBox(height: 2),
                  Text(value,
                      style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF374151))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
