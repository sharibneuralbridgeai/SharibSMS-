import 'package:flutter/material.dart';
import 'package:sms3/core/constants/App_colors.dart';
import 'package:sms3/core/constants/App_text.dart';

class ClassCard extends StatelessWidget {
  final String className;
  final int totalSections;
  final VoidCallback onTap;
  final VoidCallback onEdit;

  const ClassCard({
    required this.className,
    required this.totalSections,
    required this.onTap,
    required this.onEdit,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: AppColors.primary, width: 1),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "$className  >",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${AppStrings.totalSections} $totalSections",
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.teal,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.edit, color: AppColors.primary, size: 20),
                onPressed: onEdit,
                tooltip: AppStrings.renameOrSections,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
