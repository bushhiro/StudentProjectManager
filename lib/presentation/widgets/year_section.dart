import 'package:flutter/material.dart';
import '../../domain/entities/project.dart';
import 'project_card.dart';

/// A grid that lets each row's height be determined by the tallest card,
/// avoiding fixed-aspect-ratio overflow entirely.
class ProjectsGrid extends StatelessWidget {
  final List<Project> projects;
  const ProjectsGrid({super.key, required this.projects});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = (constraints.maxWidth / 380).floor().clamp(1, 4);
        return _WrapGrid(
          crossAxisCount: crossAxisCount,
          spacing: 14,
          children: projects.map((p) => ProjectCard(project: p)).toList(),
        );
      },
    );
  }
}

class _WrapGrid extends StatelessWidget {
  final int crossAxisCount;
  final double spacing;
  final List<Widget> children;

  const _WrapGrid({
    required this.crossAxisCount,
    required this.spacing,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final rows = <List<Widget>>[];
    for (var i = 0; i < children.length; i += crossAxisCount) {
      rows.add(children.sublist(i, (i + crossAxisCount).clamp(0, children.length)));
    }

    return Column(
      children: rows.map((row) {
        return Padding(
          padding: EdgeInsets.only(bottom: spacing),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < row.length; i++) ...[
                if (i > 0) SizedBox(width: spacing),
                Expanded(child: row[i]),
              ],
              // Fill empty slots in last row
              for (var i = row.length; i < crossAxisCount; i++) ...[
                SizedBox(width: spacing),
                const Expanded(child: SizedBox()),
              ],
            ],
          ),
        );
      }).toList(),
    );
  }
}

class YearSection extends StatelessWidget {
  final int year;
  final List<Project> projects;

  const YearSection({super.key, required this.year, required this.projects});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Year $year',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '${projects.length} project${projects.length == 1 ? '' : 's'}',
                style: TextStyle(
                  color: Colors.grey[500],
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            final crossAxisCount = (constraints.maxWidth / 380).floor().clamp(1, 4);
            return _WrapGrid(
              crossAxisCount: crossAxisCount,
              spacing: 14,
              children: projects.map((p) => ProjectCard(project: p)).toList(),
            );
          },
        ),
        const SizedBox(height: 28),
      ],
    );
  }
}
