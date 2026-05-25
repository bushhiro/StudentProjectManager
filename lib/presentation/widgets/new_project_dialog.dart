import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../domain/entities/project_application.dart';
import '../providers/project_provider.dart';

class NewProjectDialog extends StatefulWidget {
  final ProjectState state;
  const NewProjectDialog({super.key, required this.state});

  @override
  State<NewProjectDialog> createState() => _NewProjectDialogState();
}

class _NewProjectDialogState extends State<NewProjectDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl       = TextEditingController();
  final _descCtrl        = TextEditingController();
  final _initiatorCtrl   = TextEditingController();
  final _memberCountCtrl = TextEditingController(text: '1');

  ProjectDuration _duration = ProjectDuration.oneSemester;
  ApplicationProjectStatus _status = ApplicationProjectStatus.notStarted;
  final List<String> _selectedTags = [];

  // Базовая теговая база
  static const List<String> _tagDatabase = [
    // Languages
    'Python', 'Java', 'Dart', 'C++', 'C#', 'JavaScript', 'TypeScript',
    'Kotlin', 'Swift', 'Go', 'Rust', 'PHP', 'Ruby', 'Scala', 'R',
    // Frontend
    'Flutter', 'React', 'Vue.js', 'Angular', 'HTML/CSS', 'Tailwind',
    'Next.js', 'Svelte', 'Bootstrap',
    // Backend
    'Node.js', 'Django', 'FastAPI', 'Spring', 'Flask', 'Laravel',
    'Express.js', 'NestJS', 'ASP.NET', 'GraphQL', 'REST API',
    // Mobile
    'Android', 'iOS', 'React Native', 'Ionic',
    // Databases
    'PostgreSQL', 'MySQL', 'MongoDB', 'Redis', 'SQLite', 'Firebase',
    'Cassandra', 'Elasticsearch', 'SQL',
    // DevOps & Cloud
    'Docker', 'Kubernetes', 'AWS', 'GCP', 'Azure', 'Terraform',
    'CI/CD', 'GitHub Actions', 'Jenkins', 'Linux', 'Nginx',
    // AI / ML
    'TensorFlow', 'PyTorch', 'Keras', 'Scikit-learn', 'OpenCV',
    'BERT', 'NLP', 'CNN', 'ML', 'Computer Vision', 'LLM',
    // IoT & Hardware
    'Arduino', 'Raspberry Pi', 'IoT', 'MQTT', 'Embedded',
    // Blockchain
    'Solidity', 'Ethereum', 'Web3.js', 'Hardhat', 'Smart Contracts',
    // Other
    'Git', 'WebSocket', 'gRPC', 'Microservices', 'ARCore', 'Unity',
    'Wireshark', 'Stripe', 'OpenAPI',
  ];

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _initiatorCtrl.dispose();
    _memberCountCtrl.dispose();
    super.dispose();
  }

  void _toggleTag(String tag) {
    setState(() {
      if (_selectedTags.contains(tag)) {
        _selectedTags.remove(tag);
      } else {
        _selectedTags.add(tag);
      }
    });
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final app = ProjectApplication(
      id: DateTime.now().millisecondsSinceEpoch,
      title: _titleCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      initiator: _initiatorCtrl.text.trim(),
      memberCount: int.tryParse(_memberCountCtrl.text.trim()) ?? 1,
      duration: _duration,
      projectStatus: _status,
      submittedAt: DateTime.now(),
      tags: List.unmodifiable(_selectedTags),
    );

    widget.state.submitApplication(app);
    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white, size: 18),
            SizedBox(width: 10),
            Text('Заявка отправлена на рассмотрение'),
          ],
        ),
        backgroundColor: const Color(0xFF10B981),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: 520,
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.88,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Шапка ───────────────────────────────────────────────────
            Container(
              padding: const EdgeInsets.fromLTRB(24, 20, 16, 18),
              decoration: const BoxDecoration(
                color: Color(0xFF1A1A2E),
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.assignment_add,
                      color: Colors.white, size: 22),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Заявка на проект',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white70, size: 20),
                    onPressed: () => Navigator.pop(context),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white10,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ],
              ),
            ),

            // ── Форма ───────────────────────────────────────────────────
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 1. Название
                      _label('1. Название проекта *'),
                      const SizedBox(height: 6),
                      _textField(
                        controller: _titleCtrl,
                        hint: 'Введите название проекта',
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Обязательное поле'
                            : null,
                      ),

                      const SizedBox(height: 16),

                      // 2. Описание
                      _label('2. Описание проекта *'),
                      const SizedBox(height: 6),
                      _textField(
                        controller: _descCtrl,
                        hint: 'Опишите цели и содержание проекта...',
                        maxLines: 3,
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Обязательное поле'
                            : null,
                      ),

                      const SizedBox(height: 16),

                      // 3. Инициатор
                      _label('3. Инициатор проекта *'),
                      const SizedBox(height: 6),
                      _textField(
                        controller: _initiatorCtrl,
                        hint: 'ФИО инициатора или название организации',
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Обязательное поле'
                            : null,
                      ),

                      const SizedBox(height: 16),

                      // 4. Количество участников
                      _label('4. Количество участников *'),
                      const SizedBox(height: 6),
                      _textField(
                        controller: _memberCountCtrl,
                        hint: 'Например: 4',
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Обязательное поле';
                          }
                          final n = int.tryParse(v);
                          if (n == null || n < 1) {
                            return 'Введите число от 1';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 16),

                      // 5. Ожидаемое время
                      _label('5. Ожидаемое время на создание'),
                      const SizedBox(height: 8),
                      _durationSelector(),

                      const SizedBox(height: 16),

                      // 6. Статус
                      _label('6. Статус проекта'),
                      const SizedBox(height: 8),
                      _statusSelector(),

                      const SizedBox(height: 16),

                      // 7. Теги стека технологий
                      _label('7. Стек технологий'),
                      const SizedBox(height: 8),
                      _TagSelector(
                        tagDatabase: _tagDatabase,
                        selectedTags: _selectedTags,
                        onToggle: _toggleTag,
                      ),

                      const SizedBox(height: 6),
                    ],
                  ),
                ),
              ),
            ),

            // ── Кнопки ───────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 14, 24, 20),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        side: const BorderSide(color: Color(0xFFE5E7EB)),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('Отмена',
                          style: TextStyle(
                              color: Color(0xFF6B7280),
                              fontWeight: FontWeight.w500)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1A1A2E),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('Отправить заявку',
                          style: TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 14.5)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Выбор длительности ────────────────────────────────────────────────────

  Widget _durationSelector() {
    return Column(
      children: ProjectDuration.values.map((d) {
        final selected = _duration == d;
        return GestureDetector(
          onTap: () => setState(() => _duration = d),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              color: selected
                  ? const Color(0xFF1A1A2E)
                  : const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: selected
                    ? const Color(0xFF1A1A2E)
                    : const Color(0xFFE5E7EB),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  selected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  size: 18,
                  color: selected ? Colors.white : const Color(0xFF9CA3AF),
                ),
                const SizedBox(width: 10),
                Text(
                  d.label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: selected ? Colors.white : const Color(0xFF374151),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  // ── Выбор статуса ────────────────────────────────────────────────────────

  Widget _statusSelector() {
    final colorMap = {
      ApplicationProjectStatus.notStarted: const Color(0xFF6B7280),
      ApplicationProjectStatus.wip: const Color(0xFFD97706),
      ApplicationProjectStatus.completed: const Color(0xFF16A34A),
    };

    return Row(
      children: ApplicationProjectStatus.values.map((s) {
        final selected = _status == s;
        final accent = colorMap[s]!;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _status = s),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              margin: EdgeInsets.only(
                right: s != ApplicationProjectStatus.completed ? 8 : 0,
              ),
              padding: const EdgeInsets.symmetric(vertical: 11),
              decoration: BoxDecoration(
                color: selected ? accent.withOpacity(0.1) : const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: selected ? accent : const Color(0xFFE5E7EB),
                  width: selected ? 1.5 : 1,
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    s == ApplicationProjectStatus.notStarted
                        ? Icons.hourglass_empty
                        : s == ApplicationProjectStatus.wip
                            ? Icons.autorenew
                            : Icons.check_circle_outline,
                    size: 20,
                    color: selected ? accent : const Color(0xFF9CA3AF),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    s.label,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: selected ? accent : const Color(0xFF6B7280),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  // ── Вспомогательные виджеты ───────────────────────────────────────────────

  Widget _label(String text) => Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Color(0xFF374151),
        ),
      );

  Widget _textField({
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter> inputFormatters = const [],
    String? Function(String?)? validator,
  }) =>
      TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        validator: validator,
        style: const TextStyle(fontSize: 14, color: Color(0xFF111827)),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:
                const BorderSide(color: Color(0xFF1A1A2E), width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFEF4444)),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:
                const BorderSide(color: Color(0xFFEF4444), width: 1.5),
          ),
          filled: true,
          fillColor: const Color(0xFFFAFAFA),
        ),
      );
}

// Теговый селектор с поиском
class _TagSelector extends StatefulWidget {
  final List<String> tagDatabase;
  final List<String> selectedTags;
  final void Function(String) onToggle;

  const _TagSelector({
    required this.tagDatabase,
    required this.selectedTags,
    required this.onToggle,
  });

  @override
  State<_TagSelector> createState() => _TagSelectorState();
}

class _TagSelectorState extends State<_TagSelector> {
  final _searchCtrl = TextEditingController();
  bool _isOpen = false;
  String _query = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = widget.tagDatabase
        .where((t) => t.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Выбранные теги
        if (widget.selectedTags.isNotEmpty) ...
          [
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: widget.selectedTags.map((tag) {
                return GestureDetector(
                  onTap: () => widget.onToggle(tag),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A2E),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(tag,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w500)),
                        const SizedBox(width: 5),
                        const Icon(Icons.close,
                            size: 13, color: Colors.white70),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 8),
          ],

        // Кнопка открытия / поле поиска
        GestureDetector(
          onTap: () => setState(() => _isOpen = !_isOpen),
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: _isOpen
                    ? const Color(0xFF1A1A2E)
                    : const Color(0xFFE5E7EB),
                width: _isOpen ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.label_outline,
                    size: 16, color: Color(0xFF9CA3AF)),
                const SizedBox(width: 8),
                Text(
                  widget.selectedTags.isEmpty
                      ? 'Выберите технологии...'
                      : 'Добавить ещё →',
                  style: TextStyle(
                    fontSize: 14,
                    color: widget.selectedTags.isEmpty
                        ? const Color(0xFF9CA3AF)
                        : const Color(0xFF374151),
                  ),
                ),
                const Spacer(),
                Icon(
                  _isOpen
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  size: 18,
                  color: const Color(0xFF6B7280),
                ),
              ],
            ),
          ),
        ),

        // Дропдаун с поиском и списком тегов
        if (_isOpen)
          Container(
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFE5E7EB)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                // Поле поиска
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: TextField(
                    controller: _searchCtrl,
                    autofocus: true,
                    onChanged: (v) => setState(() => _query = v),
                    style: const TextStyle(fontSize: 13.5),
                    decoration: InputDecoration(
                      hintText: 'Поиск технологии...',
                      hintStyle: const TextStyle(
                          color: Color(0xFF9CA3AF), fontSize: 13.5),
                      prefixIcon: const Icon(Icons.search,
                          size: 18, color: Color(0xFF9CA3AF)),
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide:
                            const BorderSide(color: Color(0xFFE5E7EB)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide:
                            const BorderSide(color: Color(0xFFE5E7EB)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                            color: Color(0xFF1A1A2E), width: 1.5),
                      ),
                      filled: true,
                      fillColor: const Color(0xFFF9FAFB),
                    ),
                  ),
                ),
                // Список тегов
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 180),
                  child: filtered.isEmpty
                      ? const Padding(
                          padding: EdgeInsets.all(16),
                          child: Text('Ничего не найдено',
                              style: TextStyle(
                                  color: Color(0xFF9CA3AF),
                                  fontSize: 13)),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          itemCount: filtered.length,
                          itemBuilder: (context, i) {
                            final tag = filtered[i];
                            final selected =
                                widget.selectedTags.contains(tag);
                            return InkWell(
                              onTap: () {
                                widget.onToggle(tag);
                                _searchCtrl.clear();
                                setState(() => _query = '');
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 9),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(tag,
                                          style: TextStyle(
                                            fontSize: 13.5,
                                            color: selected
                                                ? const Color(0xFF1A1A2E)
                                                : const Color(0xFF374151),
                                            fontWeight: selected
                                                ? FontWeight.w600
                                                : FontWeight.normal,
                                          )),
                                    ),
                                    if (selected)
                                      const Icon(Icons.check,
                                          size: 16,
                                          color: Color(0xFF1A1A2E)),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
