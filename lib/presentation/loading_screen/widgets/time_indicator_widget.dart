import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class TimeIndicatorWidget extends StatelessWidget {
  final int elapsedSeconds;
  final int estimatedTotalSeconds;

  const TimeIndicatorWidget({
    Key? key,
    required this.elapsedSeconds,
    required this.estimatedTotalSeconds,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final remainingSeconds = (estimatedTotalSeconds - elapsedSeconds)
        .clamp(0, estimatedTotalSeconds);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: isDark
            ? AppTheme.surfaceDark.withValues(alpha: 0.8)
            : AppTheme.surfaceLight.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark
              ? AppTheme.outlineDark.withValues(alpha: 0.5)
              : AppTheme.outlineLight.withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomIconWidget(
            iconName: 'schedule',
            color: isDark
                ? AppTheme.textMediumEmphasisDark
                : AppTheme.textMediumEmphasisLight,
            size: 16,
          ),
          SizedBox(width: 2.w),
          Text(
            remainingSeconds > 0
                ? 'Est. ${remainingSeconds}s remaining'
                : 'Almost done...',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isDark
                      ? AppTheme.textMediumEmphasisDark
                      : AppTheme.textMediumEmphasisLight,
                  fontWeight: FontWeight.w400,
                ),
          ),
        ],
      ),
    );
  }
}
