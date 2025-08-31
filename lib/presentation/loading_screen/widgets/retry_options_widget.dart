import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class RetryOptionsWidget extends StatelessWidget {
  final VoidCallback onRetry;
  final VoidCallback onGoBack;

  const RetryOptionsWidget({
    Key? key,
    required this.onRetry,
    required this.onGoBack,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.all(6.w),
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.surfaceDark : AppTheme.surfaceLight,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.getShadowColor(isLight: !isDark),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Error Icon
          Container(
            width: 16.w,
            height: 16.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDark
                  ? AppTheme.errorDark.withValues(alpha: 0.1)
                  : AppTheme.errorLight.withValues(alpha: 0.1),
            ),
            child: Center(
              child: CustomIconWidget(
                iconName: 'error_outline',
                color: isDark ? AppTheme.errorDark : AppTheme.errorLight,
                size: 32,
              ),
            ),
          ),

          SizedBox(height: 3.h),

          // Error Title
          Text(
            'Processing Timeout',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: isDark
                      ? AppTheme.textHighEmphasisDark
                      : AppTheme.textHighEmphasisLight,
                  fontWeight: FontWeight.w600,
                ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 1.h),

          // Error Description
          Text(
            'The AI processing is taking longer than expected. This might be due to high server load or network issues.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isDark
                      ? AppTheme.textMediumEmphasisDark
                      : AppTheme.textMediumEmphasisLight,
                ),
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),

          SizedBox(height: 4.h),

          // Troubleshooting Tips
          Container(
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              color: isDark
                  ? AppTheme.warningDark.withValues(alpha: 0.1)
                  : AppTheme.warningLight.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isDark
                    ? AppTheme.warningDark.withValues(alpha: 0.3)
                    : AppTheme.warningLight.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'lightbulb_outline',
                      color:
                          isDark ? AppTheme.warningDark : AppTheme.warningLight,
                      size: 16,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      'Troubleshooting Tips:',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: isDark
                                ? AppTheme.warningDark
                                : AppTheme.warningLight,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
                SizedBox(height: 1.h),
                ..._buildTroubleshootingTips(context, isDark),
              ],
            ),
          ),

          SizedBox(height: 4.h),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onGoBack,
                  icon: CustomIconWidget(
                    iconName: 'arrow_back',
                    color: isDark
                        ? AppTheme.textMediumEmphasisDark
                        : AppTheme.textMediumEmphasisLight,
                    size: 18,
                  ),
                  label: Text(
                    'Go Back',
                    style: TextStyle(
                      color: isDark
                          ? AppTheme.textMediumEmphasisDark
                          : AppTheme.textMediumEmphasisLight,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 1.5.h),
                    side: BorderSide(
                      color:
                          isDark ? AppTheme.outlineDark : AppTheme.outlineLight,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 4.w),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: onRetry,
                  icon: CustomIconWidget(
                    iconName: 'refresh',
                    color: isDark
                        ? AppTheme.onPrimaryDark
                        : AppTheme.onPrimaryLight,
                    size: 18,
                  ),
                  label: Text(
                    'Try Again',
                    style: TextStyle(
                      color: isDark
                          ? AppTheme.onPrimaryDark
                          : AppTheme.onPrimaryLight,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 1.5.h),
                    backgroundColor:
                        isDark ? AppTheme.primaryDark : AppTheme.primaryLight,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _buildTroubleshootingTips(BuildContext context, bool isDark) {
    final tips = [
      'Check your internet connection',
      'Try with shorter text content',
      'Wait a moment and retry',
    ];

    return tips
        .map((tip) => Padding(
              padding: EdgeInsets.only(bottom: 0.5.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '• ',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isDark
                              ? AppTheme.textMediumEmphasisDark
                              : AppTheme.textMediumEmphasisLight,
                        ),
                  ),
                  Expanded(
                    child: Text(
                      tip,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: isDark
                                ? AppTheme.textMediumEmphasisDark
                                : AppTheme.textMediumEmphasisLight,
                          ),
                    ),
                  ),
                ],
              ),
            ))
        .toList();
  }
}
