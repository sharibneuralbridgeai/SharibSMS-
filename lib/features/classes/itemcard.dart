import 'package:flutter/material.dart';
import 'package:sms3/core/constants/App_colors.dart';

class ItemCard extends StatelessWidget {
  final String name;
  final int capacity;
  final int strength;
  final VoidCallback onEdit;
  final VoidCallback onOpen;

  const ItemCard({
    super.key,
    required this.name,
    required this.capacity,
    required this.strength,
    required this.onEdit,
    required this.onOpen,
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
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text("$name  >", style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(
                  "Capacity : $capacity",
                  style: const TextStyle(
                    color: Colors.teal,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ]),
              Row(
                children: [
                  Text("Strength : $strength"),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.edit, size: 20, color: AppColors.primary),
                    onPressed: onEdit,
                    tooltip: "Edit",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
