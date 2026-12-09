import 'package:flutter/material.dart';

import '../models/activity_model.dart';
import '../theme/app_colors.dart';
import 'app_network_image.dart';
import 'pressable_scale.dart';

class ActivityCard extends StatelessWidget {
  const ActivityCard({
    super.key,
    required this.activity,
    this.onTap,
    this.isDone = false,
  });

  final Activity activity;
  final VoidCallback? onTap;
  final bool isDone;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      child: Row(
        children: [
          AppNetworkImage(
            url: activity.imageUrl,
            width: 56,
            height: 56,
            borderRadius: BorderRadius.circular(14),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    decoration: isDone ? TextDecoration.lineThrough : null,
                    color: isDone ? AppColors.textSecondary : AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  activity.timeLabel,
                  style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border),
            ),
            child: Icon(
              isDone ? Icons.check_rounded : Icons.chevron_right_rounded,
              size: 18,
              color: isDone ? AppColors.success : AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
