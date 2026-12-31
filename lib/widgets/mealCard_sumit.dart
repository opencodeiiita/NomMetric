import 'package:flutter/material.dart';

/// Meal slot shown by [MealCardSumit].
enum MealTypeSumit { breakfast, lunch, dinner }

/// Reusable meal card for the NomMetric meal list.
///
/// All content is passed through the constructor, so the same widget can
/// show any meal. UI only: it performs no navigation and no backend calls.
class MealCardSumit extends StatelessWidget {
  final String mealName;
  final MealTypeSumit mealType;
  final String? description;
  final String? timeLabel;
  final IconData icon;
  final ImageProvider? image;
  final VoidCallback? onTap;

  const MealCardSumit({
    super.key,
    required this.mealName,
    required this.mealType,
    this.description,
    this.timeLabel,
    this.icon = Icons.restaurant_menu,
    this.image,
    this.onTap,
  });

  String get _mealTypeLabel {
    switch (mealType) {
      case MealTypeSumit.breakfast:
        return 'Breakfast';
      case MealTypeSumit.lunch:
        return 'Lunch';
      case MealTypeSumit.dinner:
        return 'Dinner';
    }
  }

  IconData get _mealTypeIcon {
    switch (mealType) {
      case MealTypeSumit.breakfast:
        return Icons.free_breakfast;
      case MealTypeSumit.lunch:
        return Icons.lunch_dining;
      case MealTypeSumit.dinner:
        return Icons.dinner_dining;
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color accent = Colors.orange.shade800;

    return Card(
      elevation: 1,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                  image: image == null
                      ? null
                      : DecorationImage(image: image!, fit: BoxFit.cover),
                ),
                child: image == null
                    ? Icon(icon, color: accent, size: 28)
                    : null,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      mealName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (description != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        description!,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.35,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ],
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        _MealChipSumit(
                          icon: _mealTypeIcon,
                          label: _mealTypeLabel,
                          color: accent,
                        ),
                        if (timeLabel != null)
                          _MealChipSumit(
                            icon: Icons.schedule,
                            label: timeLabel!,
                            color: Colors.grey.shade700,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              if (onTap != null)
                Icon(Icons.chevron_right, color: Colors.grey.shade500),
            ],
          ),
        ),
      ),
    );
  }
}

class _MealChipSumit extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _MealChipSumit({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
