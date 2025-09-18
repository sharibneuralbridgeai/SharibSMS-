import 'package:flutter/material.dart';
import 'package:sms3/core/constants/App_colors.dart';
import 'package:sms3/core/widgets/ProgressOverview.dart';
import 'package:sms3/core/widgets/Topperformers.dart';
import 'package:sms3/core/widgets/statsgrid.dart';
import 'package:sms3/core/constants/App_colors.dart';

class Scrolling extends StatelessWidget {
  final ValueChanged<String> onMenuSelect; // ✅ callback to parent

  const Scrolling({super.key, required this.onMenuSelect});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 8),

        /// ✅ Horizontal Menu Bar
        SizedBox(
          height: 95,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: [
              _MenuCategory(
                  icon: Icons.dashboard,
                  label: "Dashboard",
                  color: AppColors.iconDashboard,
                  onTap: () => onMenuSelect("dashboard")),
              _MenuCategory(
                  icon: Icons.class_,
                  label: "Class",
                  color: AppColors.iconClass,
                  onTap: () => onMenuSelect("classes")),
              _MenuCategory(
                  icon: Icons.book,
                  label: "Subject",
                  color: AppColors.iconSubject,
                  onTap: () => onMenuSelect("subjects")),
              _MenuCategory(
                  icon: Icons.person,
                  label: "Student",
                  color: AppColors.iconStudent,
                  onTap: () => onMenuSelect("students")),
              _MenuCategory(
                  icon: Icons.person_outline,
                  label: "Staff",
                  color: AppColors.iconStaff,
                  onTap: () => onMenuSelect("staff")),
              _MenuCategory(
                  icon: Icons.fact_check,
                  label: "Attendance",
                  color: AppColors.iconAttendance,
                  onTap: () => onMenuSelect("attendance")),
              _MenuCategory(
                  icon: Icons.assignment,
                  label: "Exams",
                  color: AppColors.iconExams,
                  onTap: () => onMenuSelect("exams")),
              _MenuCategory(
                  icon: Icons.currency_rupee,
                  label: "Fees",
                  color: AppColors.iconFees,
                  onTap: () => onMenuSelect("fees")),
              _MenuCategory(
                  icon: Icons.feedback_outlined,
                  label: "Complains",
                  color: AppColors.iconComplains,
                  onTap: () => onMenuSelect("complains")),
              _MenuCategory(
                  icon: Icons.restaurant,
                  label: "Canteen",
                  color: AppColors.iconCanteen,
                  onTap: () => onMenuSelect("canteen")),
              _MenuCategory(
                  icon: Icons.sports,
                  label: "Sports",
                  color: AppColors.iconSports,
                  onTap: () => onMenuSelect("sports")),
              _MenuCategory(
                  icon: Icons.inventory_2,
                  label: "Inventory",
                  color: AppColors.iconInventory,
                  onTap: () => onMenuSelect("inventory")),
              _MenuCategory(
                  icon: Icons.admin_panel_settings,
                  label: "Duty",
                  color: AppColors.iconDuty,
                  onTap: () => onMenuSelect("duty")),
              _MenuCategory(
                  icon: Icons.logout,
                  label: "Logout",
                  color: AppColors.iconLogout,
                  onTap: () => onMenuSelect("logout")),
            ],
          ),
        ),

        const SizedBox(height: 8),

        /// ✅ Rest of Dashboard content
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                StatsGrid(),
                SizedBox(height: 16),
                TopPerformers(),
                SizedBox(height: 16),
                ProgressOverview(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// ✅ Reusable widget for each horizontal menu item
class _MenuCategory extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap; // ✅ added

  const _MenuCategory({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap, // ✅ open screen
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 80,
        margin: const EdgeInsets.symmetric(horizontal: 6),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: color.withOpacity(0.12), // light background
              child: Icon(icon, size: 28, color: color),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
