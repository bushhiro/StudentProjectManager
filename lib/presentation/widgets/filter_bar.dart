import 'package:flutter/material.dart';
import '../providers/project_provider.dart';

class FilterBar extends StatelessWidget {
  final ProjectState state;
  const FilterBar({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final tabs = ['Work in Progress', 'Planned', 'Completed', 'All Projects'];
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 6, right: 2),
                child: Icon(Icons.folder_outlined,
                    size: 17, color: Colors.grey[500]),
              ),
              ...tabs.map((tab) => _TabButton(
                    label: tab,
                    isActive: state.filterStatus == tab,
                    onTap: () => state.setFilterStatus(tab),
                  )),
            ],
          ),
        ),
      ],
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _TabButton({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF1A1A2E) : Colors.transparent,
          borderRadius: BorderRadius.circular(7),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isActive ? Colors.white : Colors.grey[600],
          ),
        ),
      ),
    );
  }
}
