/* import 'package:flutter/material.dart';
import '../constants/App_colors.dart';

class SideBar extends StatefulWidget {
  final Function(String) onItemSelected;
  const SideBar({super.key, required this.onItemSelected});

  @override
  State<SideBar> createState() => _SideBarState();
}

class _SideBarState extends State<SideBar> {
  String _selected = 'dashboard';
  bool _registrationOpen = false;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.background,
      child: SafeArea(
        child: Container(
          color: AppColors.primary,
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 10),
            children: [
              const SizedBox(height: 6),

              _tile(keyName: 'dashboard', icon: Icons.dashboard, label: 'Dashboard'),
              _tile(keyName: 'classes', icon: Icons.class_, label: 'Class'),
              _tile(keyName: 'subjects', icon: Icons.book_outlined, label: 'Subject'),

              const SizedBox(height: 4),
              _headerTile(
                icon: Icons.app_registration,
                label: 'Manage Registration',
                opened: _registrationOpen,
                onTap: () => setState(() => _registrationOpen = !_registrationOpen),
              ),
              if (_registrationOpen) ...[
                const SizedBox(height: 6),
                _subItem('students', 'Student'),
                const SizedBox(height: 6),
                _subItem('staff', 'Staff'),
              ],

              const SizedBox(height: 6),
              _tile(keyName: 'attendance', icon: Icons.people_alt_outlined, label: 'Manage Attendance'),
              _tile(keyName: 'exams', icon: Icons.assignment_outlined, label: 'Manage Exams'),
              _tile(keyName: 'fee', icon: Icons.attach_money, label: 'Manage Fee'),
              _tile(keyName: 'complains', icon: Icons.report_gmailerrorred_outlined, label: 'Manage Complains'),
              _tile(keyName: 'canteen', icon: Icons.restaurant, label: 'Manage Canteen'),
              _tile(keyName: 'sports', icon: Icons.sports_soccer, label: 'Manage Sports'),
              _tile(keyName: 'inventory', icon: Icons.inventory_2_outlined, label: 'Manage Inventory'),
              _tile(keyName: 'duty', icon: Icons.badge_outlined, label: 'Manage Duty'),
              _tile(keyName: 'hostels', icon: Icons.hotel_outlined, label: 'Manage Hostels'),

              const Divider(color: AppColors.divider, height: 24, thickness: 0.6),
              _tile(keyName: 'logout', icon: Icons.logout, label: 'Logout', onTap: () {}),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tile({
    required String keyName,
    required IconData icon,
    required String label,
    VoidCallback? onTap,
  }) {
    final bool isSelected = _selected == keyName;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: InkWell(
        onTap: () {
          setState(() => _selected = keyName);
          widget.onItemSelected(keyName);
          Navigator.pop(context); // ✅ closes drawer immediately
        },
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 40,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.menuSelected.withOpacity(0.25) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Icon(icon, size: 18, color: AppColors.textLight),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(color: AppColors.textLight, fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _headerTile({
    required IconData icon,
    required String label,
    required bool opened,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 40,
          decoration: BoxDecoration(
            color: opened ? AppColors.menuSelected.withOpacity(0.30) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Icon(icon, size: 18, color: AppColors.textLight),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(color: AppColors.textLight, fontSize: 13),
                ),
              ),
              Icon(opened ? Icons.expand_less : Icons.expand_more,
                  color: AppColors.textLight, size: 18),
            ],
          ),
        ),
      ),
    );
  }

  Widget _subItem(String keyName, String label) {
    final bool isSelected = _selected == keyName;
    return Padding(
      padding: const EdgeInsets.only(left: 24, right: 12),
      child: InkWell(
        onTap: () {
          setState(() => _selected = keyName);
          widget.onItemSelected(keyName);
          Navigator.pop(context); // ✅ closes drawer immediately
        },
        borderRadius: BorderRadius.circular(6),
        child: Container(
          height: 36,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.accent.withOpacity(0.95) : AppColors.accent.withOpacity(0.85),
            borderRadius: BorderRadius.circular(6),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          alignment: Alignment.centerLeft,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.textLight,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
*/