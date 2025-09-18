import 'package:flutter/material.dart';
import 'package:sms3/core/constants/App_text.dart';
import 'package:sms3/features/classes/StudentCard.dart';
import 'package:sms3/features/classes/search_box_and_SquareButton.dart';
import 'package:sms3/features/classes/student_profile.dart';
import 'package:sms3/model/ClassScreenModel.dart';

class StudentsScreen extends StatefulWidget {
  final String className;
  final String sectionOrSubjectName;
  final List<Student> initialStudents;
  final ValueChanged<List<Student>> onChanged;

  const StudentsScreen({
    super.key,
    required this.className,
    required this.sectionOrSubjectName,
    required this.initialStudents,
    required this.onChanged,
  });

  @override
  State<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends State<StudentsScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  final GlobalKey _addKey = GlobalKey();
  late List<Student> _students;

  @override
  void initState() {
    super.initState();
    _students = List<Student>.from(widget.initialStudents);
    _reindexRolls();
  }

  void _reindexRolls() {
    for (int i = 0; i < _students.length; i++) {
      _students[i].roll = i + 1;
    }
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = _searchCtrl.text.trim().toLowerCase();
    final filtered = _students.where((s) {
      final name = s.name.toLowerCase();
      final email = s.email.toLowerCase();
      final track = s.track.toLowerCase();
      return name.contains(q) || email.contains(q) || track.contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.className} > ${widget.sectionOrSubjectName} > Student Details"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_forward),
          onPressed: () {
            widget.onChanged(_students);
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () {
              widget.onChanged(_students);
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: SearchBox(
                    controller: _searchCtrl,
                    hint: AppStrings.searchHint,
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const SizedBox(width: 10),
                SquareButton(key: _addKey, icon: Icons.add, onTap: _addStudent),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: filtered.isEmpty
                  ? const Center(child: Text("No students"))
                  : ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (_, i) {
                        final s = filtered[i];
                       return StudentCard(
  roll: s.roll,
  name: s.name,
  track: s.track,
  subjects: s.subjects,
  email: s.email,
onTap: () {
 Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => StudentProfilePage(student: s),
  ),
);

},
  onMenu: (_) {},
);

                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addStudent() async {
    final result = await _studentDialog();
    if (result == null) return;
    setState(() {
      _students.add(result);
      _reindexRolls();
    });
  }

  
  

  Future<Student?> _studentDialog({Student? existing}) async {
    final nameCtrl = TextEditingController(text: existing?.name ?? "");
    final trackCtrl = TextEditingController(text: existing?.track ?? "General");
    final subjectsCtrl = TextEditingController(
      text: (existing?.subjects) != null && existing!.subjects.isNotEmpty
          ? existing.subjects.join(", ")
          : "Hindi, Computer",
    );
    final emailCtrl = TextEditingController(text: existing?.email ?? "");

    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(existing == null ? "Add Student" : "Edit Student"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: "Full Name"), textCapitalization: TextCapitalization.words),
              TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: "Email"), keyboardType: TextInputType.emailAddress),
              TextField(controller: trackCtrl, decoration: const InputDecoration(labelText: "Track / Stream")),
              TextField(controller: subjectsCtrl, decoration: const InputDecoration(labelText: "Subjects (comma separated)")),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Cancel")),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text("Save")),
        ],
      ),
    );

    if (ok == true) {
      final nm = nameCtrl.text.trim();
      if (nm.isEmpty) return null;
      final subj = subjectsCtrl.text
          .split(",")
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
      return Student(
        roll: 0,
        name: nm,
        track: (trackCtrl.text.trim().isEmpty ? "General" : trackCtrl.text.trim()),
        subjects: subj,
        email: emailCtrl.text.trim(),
      );
    }
    return null;
  }
}
