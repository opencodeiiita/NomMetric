import 'package:flutter/material.dart';

/// Visual tone for [StatusCardSumit].
enum StatusCardTypeSumit { info, success, warning, error }

/// Reusable status / notification card for the NomMetric home screen.
///
/// All content is passed through the constructor, so the same widget can
/// show announcements, mess notices, warnings, or general status updates.
/// UI only: it performs no navigation and no backend calls.
class StatusCardSumit extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final StatusCardTypeSumit type;
  final String? actionLabel;
  final VoidCallback? onActionPressed;
  final VoidCallback? onDismissPressed;

  const StatusCardSumit({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.type = StatusCardTypeSumit.info,
    this.actionLabel,
    this.onActionPressed,
    this.onDismissPressed,
  });

  Color get _statusColor {
    switch (type) {
      case StatusCardTypeSumit.success:
        return Colors.green.shade700;
      case StatusCardTypeSumit.warning:
        return Colors.orange.shade800;
      case StatusCardTypeSumit.error:
        return Colors.red.shade700;
      case StatusCardTypeSumit.info:
        return Colors.blue.shade700;
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color statusColor = _statusColor;

    return Card(
      elevation: 1,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(width: 5, color: statusColor),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, color: statusColor, size: 24),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            message,
                            style: TextStyle(
                              fontSize: 14,
                              height: 1.4,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          if (actionLabel != null) ...[
                            const SizedBox(height: 10),
                            TextButton(
                              onPressed: onActionPressed,
                              style: TextButton.styleFrom(
                                foregroundColor: statusColor,
                                padding: EdgeInsets.zero,
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: Text(actionLabel!),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (onDismissPressed != null)
                      IconButton(
                        icon: const Icon(Icons.close, size: 20),
                        tooltip: 'Dismiss',
                        visualDensity: VisualDensity.compact,
                        onPressed: onDismissPressed,
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
