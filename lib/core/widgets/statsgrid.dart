import 'dart:ui';

import 'package:flutter/material.dart';

class StatsGrid extends StatelessWidget {
  const StatsGrid();

  @override
  Widget build(BuildContext context) {
    final textStyleLabel = TextStyle(
      color: Colors.grey.shade600,
      fontSize: 12,
      fontWeight: FontWeight.w500,
    );
    final textStyleValue = const TextStyle(
      color: Color(0xFF0A1D57),
      fontSize: 22,
      fontWeight: FontWeight.w700,
    );

    Widget statCard({
      required IconData icon,
      required Color iconBg,
      required String value,
      required String label,
      String? delta, // like +55% or -14%
      Color? deltaColor,
    }) {
      return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              height: 38,
              width: 38,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value, style: textStyleValue),
                  const SizedBox(height: 2),
                  Text(label, style: textStyleLabel),
                ],
              ),
            ),
            if (delta != null)
              Text(
                delta,
                style: TextStyle(
                  color: deltaColor ?? Colors.green,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
          ],
        ),
      );
    }

    return GridView(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.9,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      children: [
        statCard(
          icon: Icons.people_rounded,
          iconBg: const Color(0xFF3FA4F6),
          value: '1,250',
          label: 'Total Students',
          delta: '+55%',
          deltaColor: const Color(0xFFFA8C16),
        ),
        statCard(
          icon: Icons.person_pin_rounded,
          iconBg: const Color(0xFF16C784),
          value: '85',
          label: 'Total Teachers',
          delta: '+6%',
          deltaColor: const Color(0xFF16C784),
        ),
        statCard(
          icon: Icons.verified_rounded,
          iconBg: const Color(0xFFF59E0B),
          value: '92%',
          label: 'Attendance Rate',
          delta: '+8%',
          deltaColor: const Color(0xFF16C784),
        ),
        statCard(
          icon: Icons.currency_rupee_rounded,
          iconBg: const Color(0xFF8B5CF6),
          value: '₹5,400',
          label: 'Pending Fees',
          delta: '-14%',
          deltaColor: const Color(0xFFEF4444),
        ),
      ],
    );
  }
}
