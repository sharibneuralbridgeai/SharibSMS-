import 'package:flutter/material.dart';
import 'package:sms3/features/classes/class_screen.dart';
import 'package:sms3/features/classes/class_student_screen.dart';
import 'package:sms3/features/classes/itemcard.dart';
import 'package:sms3/features/classes/search_box_and_SquareButton.dart';
import 'package:sms3/model/ClassScreenModel.dart';

class SectionsOrSubjectsScreen extends StatefulWidget {
  final List<SectionOrSubject> items = [];             // ✅ public items list
  final Map<String, List<Student>> studentsByItem = {}; // ✅ public map
  final String className;
  final ScreenMode mode;

   SectionsOrSubjectsScreen({
    super.key,
    required this.className,
    required this.mode,
  });

  @override
  State<SectionsOrSubjectsScreen> createState() => _SectionsOrSubjectsScreenState();
}

class _SectionsOrSubjectsScreenState extends State<SectionsOrSubjectsScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  final GlobalKey _plusKey = GlobalKey();

  late List<SectionOrSubject> _items;
  late Map<String, List<Student>> studentsByItem;

  @override
  void initState() {
    super.initState();

    if (widget.mode == ScreenMode.subjects) {
      _items = [
        SectionOrSubject(name: "COMMERCE", capacity: 45, strength: 40),
        SectionOrSubject(name: "ARTS", capacity: 45, strength: 40),
        SectionOrSubject(name: "PCB", capacity: 45, strength: 40),
        SectionOrSubject(name: "PCM", capacity: 45, strength: 40),
      ];
      studentsByItem = {
        "COMMERCE": _seedStudents(),
        "ARTS": [],
        "PCB": [],
        "PCM": [],
      };
    } else {
      _items = [
        SectionOrSubject(name: "A", capacity: 45, strength: 40),
        SectionOrSubject(name: "B", capacity: 45, strength: 40),
        SectionOrSubject(name: "C", capacity: 45, strength: 40),
        SectionOrSubject(name: "D", capacity: 45, strength: 40),
      ];
      studentsByItem = {"A": [], "B": [], "C": [], "D": []};
    }
  }

  List<Student> _seedStudents() => List.generate(6, (i) {
        return Student(
          roll: i + 1,
          name: "Sharib Asad",
          track: "General",
          subjects: const ["Hindi", "Computer"],
          email: "techsharib23@gmail.com",
        );
      });

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = _searchCtrl.text.trim().toLowerCase();
    final filtered = _items.where((s) => s.name.toLowerCase().contains(q)).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.className} > Sections"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: SearchBox(
                    controller: _searchCtrl,
                    hint: "Search",
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const SizedBox(width: 10),
                SquareButton(
                  key: _plusKey,
                  icon: Icons.add,
                  onTap: openAddMenu,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (_, i) {
                  final s = filtered[i];
                  return ItemCard(
                    name: s.name,
                    capacity: s.capacity,
                    strength: s.strength,
                    onEdit: () => editItem(s),
                    onOpen: () {
                      final itemName = s.name;
                      final list = studentsByItem.putIfAbsent(itemName, () => []);
                      Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => StudentsScreen(
      className: widget.className,
      sectionOrSubjectName: itemName,
      initialStudents: List<Student>.from(list),
      onChanged: (updated) {
        setState(() {
          studentsByItem[itemName] = updated;
          s.strength = updated.length;
        });
      },
    ),
  ),
);

                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
   
  Future<void> openAddMenu() async {
  final RenderBox button = _plusKey.currentContext!.findRenderObject() as RenderBox;
  final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;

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
    items: [
      PopupMenuItem(
        value: "add",
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(widget.mode == ScreenMode.subjects ? "Add Subject" : "Add Section"),
            const Icon(Icons.add),
          ],
        ),
      ),
      const PopupMenuItem(
        value: "tt",
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Text("Add Time Table"), Icon(Icons.add)],
        ),
      ),
    ],
  );

  if (choice == "add") await addItem();
  if (choice == "tt") {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Add Time Table tapped")),
    );
  }
}


  Future<void> addItem() async {    // ✅ renamed public
    final nameCtrl = TextEditingController();
    final capCtrl = TextEditingController(text: "45");
    final strCtrl = TextEditingController(text: "0");

    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(widget.mode == ScreenMode.subjects ? "Add Subject" : "Add Section"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: capCtrl, decoration: const InputDecoration(labelText: "Capacity"), keyboardType: TextInputType.number),
            TextField(controller: strCtrl, decoration: const InputDecoration(labelText: "Strength"), keyboardType: TextInputType.number),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Cancel")),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text("Save")),
        ],
      ),
    );

    if (ok == true && nameCtrl.text.trim().isNotEmpty) {
      setState(() {
        final nm = nameCtrl.text.trim().toUpperCase();
        final newItem = SectionOrSubject(
          name: nm,
          capacity: int.tryParse(capCtrl.text) ?? 0,
          strength: int.tryParse(strCtrl.text) ?? 0,
        );
        _items.add(newItem);   // ✅ fixed
        studentsByItem.putIfAbsent(nm, () => []);
      });
    }
  }

  Future<void> editItem(SectionOrSubject s) async {   // ✅ already public
    final nameCtrl = TextEditingController(text: s.name);
    final capCtrl = TextEditingController(text: "${s.capacity}");
    final strCtrl = TextEditingController(text: "${s.strength}");

    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(widget.mode == ScreenMode.subjects ? "Edit Subject" : "Edit Section"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: capCtrl, decoration: const InputDecoration(labelText: "Capacity"), keyboardType: TextInputType.number),
            TextField(controller: strCtrl, decoration: const InputDecoration(labelText: "Strength"), keyboardType: TextInputType.number),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Cancel")),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text("Save")),
        ],
      ),
    );

    if (ok == true) {
      final old = s.name;
      final nm = nameCtrl.text.trim().toUpperCase();
      setState(() {
        s.name = nm;
        s.capacity = int.tryParse(capCtrl.text) ?? s.capacity;
        s.strength = int.tryParse(strCtrl.text) ?? s.strength;
        if (old != nm) {
          final list = studentsByItem.remove(old) ?? <Student>[];
          studentsByItem[nm] = list;
        }
      });
    }
  }
}
