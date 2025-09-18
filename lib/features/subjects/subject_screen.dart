import 'package:flutter/material.dart';
import 'package:sms3/core/constants/App_colors.dart';

class SubjectsScreen extends StatefulWidget {
  const SubjectsScreen({super.key});

  @override
  State<SubjectsScreen> createState() => _SubjectsScreenState();
}

class _SubjectsScreenState extends State<SubjectsScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  final GlobalKey _plusKey = GlobalKey();

  bool _selectMode = false;
  final Set<int> _selectedIds = <int>{};

  final List<_Subject> _subjects = [
    _Subject(
      id: 1,
      idx: 1,
      name: 'Java',
      teacher: 'Syed Mustafa',
      code: '587',
      description:
          'Java is a versatile, object‑oriented programming language used for developing web, mobile, and desktop applications across multiple platforms.',
    ),
    _Subject(
      id: 2,
      idx: 2,
      name: 'Maths',
      teacher: 'Maaz Khan',
      code: '243',
      description:
          'Mathematics covers algebra, geometry, and calculus to build analytical and problem‑solving skills useful across sciences and technology.',
    ),
    _Subject(
      id: 3,
      idx: 3,
      name: 'Science',
      teacher: 'Taha Ali',
      code: '243',
      description:
          'Science explores physics, chemistry, and biology with experiments and concepts that explain natural phenomena and technologies.',
    ),
    _Subject(
      id: 4,
      idx: 4,
      name: 'Python',
      teacher: 'Zubiya Khan',
      code: '200',
      description:
          'Python is a high‑level language known for readability, used in data science, automation, web development, and AI.',
    ),
    _Subject(
      id: 5,
      idx: 5,
      name: 'React',
      teacher: 'Zubiya Khan',
      code: '200',
      description:
          'React is a JavaScript library for building dynamic, component‑based user interfaces for web and native apps.',
    ),
  ];

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = _searchCtrl.text.trim().toLowerCase();
    final filtered = _subjects.where((s) {
      return s.name.toLowerCase().contains(q) ||
          s.teacher.toLowerCase().contains(q) ||
          s.code.toLowerCase().contains(q);
    }).toList();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Subject',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 12),

          // Search + Plus
          Row(
            children: [
              Expanded(
                child: _SearchBox(
                  controller: _searchCtrl,
                  hint: 'Search',
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: 10),
              _SquareButton(
                key: _plusKey,
                icon: Icons.add,
                onTap: _openMenu,
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Selection toolbar (visible only in select mode)
          if (_selectMode)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _selectedIds.isEmpty
                          ? 'Select subjects to delete'
                          : '${_selectedIds.length} selected',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed:
                        _selectedIds.isEmpty ? null : () => _confirmDelete(),
                    icon: const Icon(Icons.delete, color: Colors.red),
                    label: const Text('Delete',
                        style: TextStyle(color: Colors.red)),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton(
                    onPressed: () {
                      setState(() {
                        _selectMode = false;
                        _selectedIds.clear();
                      });
                    },
                    child: const Text('Cancel'),
                  ),
                ],
              ),
            ),

          // List
          Expanded(
            child: ListView.separated(
              itemCount: filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, i) {
                final s = filtered[i];
                final selected = _selectedIds.contains(s.id);
                return _SubjectTile(
                  subject: s,
                  selectMode: _selectMode,
                  selected: selected,
                  onSelectChanged: (val) {
                    setState(() {
                      if (val == true) {
                        _selectedIds.add(s.id);
                      } else {
                        _selectedIds.remove(s.id);
                      }
                    });
                  },
                  onTap: () {
                    if (_selectMode) {
                      // toggle checkbox on tap
                      final now = !_selectedIds.contains(s.id);
                      setState(() {
                        if (now) {
                          _selectedIds.add(s.id);
                        } else {
                          _selectedIds.remove(s.id);
                        }
                      });
                    } else {
                      _showSubjectDialog(s);
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /* ---------- Menus and actions ---------- */

  Future<void> _openMenu() async {
    final button = _plusKey.currentContext!.findRenderObject() as RenderBox;
    final overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromPoints(
        button.localToGlobal(Offset.zero, ancestor: overlay),
        button.localToGlobal(button.size.bottomRight(Offset.zero), ancestor: overlay),
      ),
      Offset.zero & overlay.size,
    );

    final choice = await showMenu<String>(
      context: context,
      position: position,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      items: const [
        PopupMenuItem(
          value: 'add',
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text('Add Subject'), Icon(Icons.add)],
          ),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text('Delete Subject'), Icon(Icons.delete, color: Colors.red)],
          ),
        ),
      ],
    ); // Popup menu configured per docs. [web:56][web:55]

    if (choice == 'add') {
      _addSubject();
    } else if (choice == 'delete') {
      setState(() {
        _selectMode = true;
        _selectedIds.clear();
      });
    }
  }

  Future<void> _confirmDelete() async {
    if (_selectedIds.isEmpty) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Subjects'),
        content: Text('Delete ${_selectedIds.length} selected subject(s)?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    ); // Confirmation via AlertDialog is standard. [web:82][web:81]

    if (ok == true) {
      setState(() {
        _subjects.removeWhere((s) => _selectedIds.contains(s.id));
        // reindex idx for visual numbering
        for (int i = 0; i < _subjects.length; i++) {
          _subjects[i].idx = i + 1;
        }
        _selectMode = false;
        _selectedIds.clear();
      });
    }
  }

  Future<void> _addSubject() async {
    final nameCtrl = TextEditingController();
    final teacherCtrl = TextEditingController();
    final codeCtrl = TextEditingController(text: '200');
    final descCtrl = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text('Add Subject'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Name')),
              TextField(controller: teacherCtrl, decoration: const InputDecoration(labelText: 'Teacher')),
              TextField(controller: codeCtrl, decoration: const InputDecoration(labelText: 'Code'), keyboardType: TextInputType.number),
              TextField(controller: descCtrl, decoration: const InputDecoration(labelText: 'Description')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Save')),
        ],
      ),
    ); // Dialog add flow. [web:82]

    if (ok == true) {
      final name = nameCtrl.text.trim();
      if (name.isEmpty) return;
      setState(() {
        final nextId = _subjects.isEmpty ? 1 : (_subjects.map((e) => e.id).reduce((a, b) => a > b ? a : b) + 1);
        final nextIdx = _subjects.length + 1;
        _subjects.add(_Subject(
          id: nextId,
          idx: nextIdx,
          name: name,
          teacher: teacherCtrl.text.trim().isEmpty ? '-' : teacherCtrl.text.trim(),
          code: codeCtrl.text.trim().isEmpty ? '200' : codeCtrl.text.trim(),
          description: descCtrl.text.trim().isEmpty ? 'Description not provided.' : descCtrl.text.trim(),
        ));
      });
    }
  }

  /* ---------- Dialog on subject tap ---------- */

  Future<void> _showSubjectDialog(_Subject s) async {
    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: Colors.blueGrey.shade100),
        ),
        insetPadding: const EdgeInsets.symmetric(horizontal: 32),
        titlePadding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
        contentPadding: const EdgeInsets.fromLTRB(24, 10, 24, 20),
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              s.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              s.code,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF2E9B99),
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        content: Text(
          s.description,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.grey.shade700,
            height: 1.35,
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actionsPadding: const EdgeInsets.only(bottom: 14),
        actions: [
          SizedBox(
            width: 120,
            height: 40,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(ctx),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 4,
                shadowColor: Colors.black26,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('Cancel'),
            ),
          ),
        ],
      ),
    ); // Alert dialog design per guidance. [web:82][web:87][web:88]
  }
}

/* ---------------- UI components ---------------- */

class _SubjectTile extends StatelessWidget {
  final _Subject subject;
  final bool selectMode;
  final bool selected;
  final ValueChanged<bool?> onSelectChanged;
  final VoidCallback onTap;

  const _SubjectTile({
    required this.subject,
    required this.selectMode,
    required this.selected,
    required this.onSelectChanged,
    required this.onTap,
  });

  static const double radius = 10;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
        side: BorderSide(color: Colors.grey.shade300, width: 1),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(radius),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              // Checkbox in selection mode
              if (selectMode) ...[
                Checkbox(
                  value: selected,
                  onChanged: onSelectChanged,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                ),
                const SizedBox(width: 8),
              ],

              // Number badge
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF2FB),
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(color: const Color(0xFFD9E0F2)),
                ),
                alignment: Alignment.center,
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    subject.idx.toString().padLeft(2, '0'),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  subject.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    subject.teacher,
                    style: const TextStyle(
                      color: Color(0xFF37B0A9),
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subject.code,
                    style: const TextStyle(
                      color: Color(0xFF9AA3AF),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      height: 1.0,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchBox extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final ValueChanged<String>? onChanged;

  const _SearchBox({required this.controller, required this.hint, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        decoration: const InputDecoration(
          prefixIcon: Icon(Icons.search, color: Colors.grey),
          hintText: 'Search',
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        ),
        style: const TextStyle(fontSize: 14),
      ),
    );
  }
}

class _SquareButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _SquareButton({required this.icon, required this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Ink(
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(12),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }
}

/* ---------------- Local model ---------------- */

class _Subject {
  final int id;   // stable ID for selection/deletion
  int idx;        // visible number
  String name;
  String teacher;
  String code;
  String description;

  _Subject({
    required this.id,
    required this.idx,
    required this.name,
    required this.teacher,
    required this.code,
    required this.description,
  });
}