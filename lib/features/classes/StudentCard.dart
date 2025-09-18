import 'package:flutter/material.dart';
import 'package:sms3/core/constants/App_colors.dart';

class StudentCard extends StatelessWidget {
  final int roll;
  final String name;
  final String track;
  final List<String> subjects;
  final String email;
  final VoidCallback onTap;
  final ValueChanged<String> onMenu;

  const StudentCard({
    required this.roll,
    required this.name,
    required this.track,
    required this.subjects,
    required this.email,
    required this.onTap,
    required this.onMenu,
  });



  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 6), // tighter card spacing
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.grey.shade300, width: 1),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), // tighter vertical padding
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Roll badge
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  roll.toString().padLeft(2, '0'),
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              // Name left, Chip + Email right, Subjects below
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min, // tighter column
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Name
                        Expanded(
                          child: Text(
                            name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        // Chip + email stacked
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                track,
                                style: const TextStyle(fontSize: 12),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              email,
                              textAlign: TextAlign.right,
                              style: TextStyle(color: Colors.grey.shade600, fontSize: 12, height: 1.0),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subjects.isEmpty ? "-" : subjects.join(", "),
                      style: TextStyle(color: Colors.grey.shade700, fontSize: 13, height: 1.1),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}