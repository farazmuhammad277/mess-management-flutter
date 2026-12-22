import 'package:flutter/material.dart';
import 'package:mess_managament/domain/menu_display/entity/menu_entity.dart';

class MenuCard extends StatelessWidget {
  final MenuEntity menuEntity;
  final bool isAdmin;
  final VoidCallback? onDelete;

  const MenuCard({
    super.key,
    required this.menuEntity,
    this.isAdmin = false,
    this.onDelete,
  });

  String _formatDate(DateTime dt) {
    final day = dt.day.toString().padLeft(2, "0");
    final month = dt.month.toString().padLeft(2, "0");
    return "$day-$month-${dt.year}";
  }

  String _joinMeal(List<String> items) {
    return items.isEmpty ? "Items Not Specified" : items.join(", ");
  }

  Widget _mealSection(String heading, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          _joinMeal(items),
          style: const TextStyle(fontSize: 16),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    menuEntity.title.isNotEmpty
                        ? menuEntity.title
                        : "Mess Menu",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Chip(
                  label: Text(
                    menuEntity.days.isNotEmpty ? menuEntity.days : "Day",
                  ),
                ),
                if (isAdmin && onDelete != null) ...[
                  const SizedBox(width: 4),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: onDelete,
                  ),
                ],
              ],
            ),
            const SizedBox(height: 6),
            Text(
              _formatDate(menuEntity.date),
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _mealSection("Breakfast", menuEntity.breakfast),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _mealSection("Lunch", menuEntity.lunch),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _mealSection("Dinner", menuEntity.dinner),
                ),
              ],
            ),
          ],

        ),
      ),
    );
  }
}