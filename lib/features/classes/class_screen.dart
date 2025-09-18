import 'package:flutter/material.dart';
import 'package:sms3/core/constants/App_colors.dart';
import 'package:sms3/core/constants/App_text.dart';
import 'package:sms3/features/classes/SectionsOrSubjectsScreen.dart';
import 'package:sms3/features/classes/class_card.dart';
import 'package:sms3/features/classes/search_box_and_SquareButton.dart';
import 'package:sms3/model/ClassScreenModel.dart';

class ClassScreen extends StatefulWidget {
  const ClassScreen({super.key});

  @override
  State<ClassScreen> createState() => _ClassScreenState();
}

class _ClassScreenState extends State<ClassScreen> {
  final TextEditingController _searchCtrl = TextEditingController();

  /// each class: SchoolClass
  final List<SchoolClass> _classes = [
    SchoolClass(name: "12th", sections: 4),
    SchoolClass(name: "11th", sections: 4),
    SchoolClass(name: "10th", sections: 4),
    SchoolClass(name: "09th", sections: 4),
    SchoolClass(name: "08th", sections: 4),
    SchoolClass(name: "07th", sections: 4),
    SchoolClass(name: "06th", sections: 4),
    SchoolClass(name: "05th", sections: 4),
    SchoolClass(name: "04th", sections: 4),
    SchoolClass(name: "03rd", sections: 4),
    SchoolClass(name: "02nd", sections: 4),
    SchoolClass(name: "01st", sections: 4),
    SchoolClass(name: "UKG", sections: 3),
    SchoolClass(name: "LKG", sections: 3),
    SchoolClass(name: "Nursery", sections: 2),
    SchoolClass(name: "Pre-Nursery", sections: 2),
  ];

  // After 10th (i.e., 11th & 12th) => Subjects; 10th & below => Sections
  bool _isSenior(String name) =>
      name.toLowerCase().startsWith('11') || name.toLowerCase().startsWith('12');

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = _searchCtrl.text.trim().toLowerCase();
    final filtered = _classes.where((c) => c.name.toLowerCase().contains(q)).toList();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            AppStrings.classTitle,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 12),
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
                icon: Icons.add,
                onTap: () => _addOrEditClass(context),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final item = filtered[i];
                return ClassCard(
                  className: item.name,
                  totalSections: item.sections,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SectionsOrSubjectsScreen(
                          className: item.name,
                          mode: _isSenior(item.name)
                              ? ScreenMode.subjects
                              : ScreenMode.sections,
                        ),
                      ),
                    );
                  },
                  onEdit: () => _addOrEditClass(context, original: item),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _addOrEditClass(BuildContext context, {SchoolClass? original}) async {
    final nameCtrl = TextEditingController(text: original?.name ?? "");
    final secCtrl = TextEditingController(text: (original?.sections ?? 4).toString());

    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(original == null ? AppStrings.addClass : AppStrings.editClass),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: "Class name")),
            TextField(
              controller: secCtrl,
              decoration: const InputDecoration(labelText: "Total sections"),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Cancel")),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text("Save")),
        ],
      ),
    );

    if (ok == true) {
      final name = nameCtrl.text.trim();
      final secs = int.tryParse(secCtrl.text.trim()) ?? 0;
      if (name.isEmpty) return;
      setState(() {
        if (original == null) {
          _classes.add(SchoolClass(name: name, sections: secs));
        } else {
          original.name = name;
          original.sections = secs;
        }
      });
    }
  }
}
/// --------------------------------------------------------------
/// SHARED LIST SCREEN (used for Sections OR Subjects)
/// --------------------------------------------------------------
enum ScreenMode { sections, subjects }

