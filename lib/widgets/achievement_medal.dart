import 'package:flutter/material.dart';
import '../models/achievement.dart';
import '../models/player.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class AchievementMedal extends StatelessWidget {
  const AchievementMedal({super.key, required this.achievement, required this.unlockedBy});

  final Achievement achievement;

  /// Jogadores que já bateram a meta desta conquista, se algum.
  final List<Player> unlockedBy;

  bool get unlocked => unlockedBy.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final color = unlocked ? achievement.color : AppColors.badgeLocked;
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: unlocked
                ? [
                    BoxShadow(
                      color: color.withValues(alpha: 0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Icon(
            unlocked ? Icons.emoji_events_rounded : Icons.lock_outline_rounded,
            color: unlocked ? Colors.white : AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: 76,
          child: Text(
            unlocked ? achievement.title : 'Bloqueada',
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.bodySmall.copyWith(
              color: unlocked ? AppColors.textPrimary : AppColors.textMuted,
              fontWeight: unlocked ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
        ),
        if (unlocked) ...[
          const SizedBox(height: 2),
          SizedBox(
            width: 76,
            child: Text(
              unlockedBy.map((p) => p.name).join(', '),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.bodySmall.copyWith(
                fontSize: 11,
                color: achievement.color,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
