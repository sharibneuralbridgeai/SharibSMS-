import 'package:flutter/material.dart';

class TopPerformers extends StatelessWidget {
  const TopPerformers();

  @override
  Widget build(BuildContext context) {
    Widget tile({
      required IconData leadingIcon,
      required Color bg,
      required String title,
      required String subtitle,
    }) {
      return ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        leading: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(leadingIcon, color: Colors.white),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle),
        dense: true,
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Top Performers',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          tile(
            leadingIcon: Icons.person_rounded,
            bg: const Color(0xFF46C27A),
            title: 'Top Student',
            subtitle: 'John Doe',
          ),
          tile(
            leadingIcon: Icons.school_rounded,
            bg: const Color(0xFF3FA4F6),
            title: 'Top Teacher',
            subtitle: 'Ms. Jane Smith',
          ),
          tile(
            leadingIcon: Icons.badge_rounded,
            bg: const Color(0xFFF0B429),
            title: 'Top Staff',
            subtitle: 'Michael Brown',
          ),
        ],
      ),
    );
  }
}
