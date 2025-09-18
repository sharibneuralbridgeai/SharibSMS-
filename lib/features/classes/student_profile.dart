import 'package:flutter/material.dart';
import 'package:sms3/model/ClassScreenModel.dart';

class StudentProfilePage extends StatefulWidget {
  final Student student;

  const StudentProfilePage({super.key, required this.student});

  @override
  State<StudentProfilePage> createState() => _StudentProfilePageState();
}


class _StudentProfilePageState extends State<StudentProfilePage> with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.student;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Details"),
        bottom: TabBar(
          controller: _tabCtrl,
          tabs: const [
            Tab(text: "Basic"),
            Tab(text: "Academic"),
            Tab(text: "Hostel"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabCtrl,
        children: [
          // Basic
          _ProfileSection(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: const NetworkImage("https://via.placeholder.com/150"), // dummy pic
                ),
                const SizedBox(height: 10),
                Text(s.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(s.email, style: TextStyle(color: Colors.grey[700])),
                const Divider(height: 30),
                _InfoRow(title: "DOB", value: "13 April 2002"),
                _InfoRow(title: "Contact", value: "+91 7869843702"),
                _InfoRow(title: "Gender", value: "Male"),
                _InfoRow(title: "Blood Group", value: "B+"),
                _InfoRow(title: "Category", value: "General"),
                _InfoRow(title: "Address", value: "Hno 2 Street no 2 Opposite Shalimar Apartment Cambridge School Road Idgah Hills Bhopal MP India"),
              ],
            ),
          ),

          // Academic
          _ProfileSection(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Previous Year Details", style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 12),
                _InfoRow(title: "School Name", value: "St. Frances' School"),
                _InfoRow(title: "Contact", value: "+91-9876786458"),
                _InfoRow(title: "Address", value: "Jinsi chauraaha e-11 idgah hills Bhopal"),
              ],
            ),
          ),

          // Hostel
          _ProfileSection(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _InfoRow(title: "Name", value: "Neural Bridge AI"),
                _InfoRow(title: "Room", value: "F-203"),
                _InfoRow(title: "Type", value: "Shared"),
                _InfoRow(title: "Address", value: "BDA Colony kohiefiza"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileSection extends StatelessWidget {
  final Widget child;
  const _ProfileSection({required this.child});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: child,
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String title;
  final String value;
  const _InfoRow({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 120, child: Text(title, style: const TextStyle(fontWeight: FontWeight.w500))),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
