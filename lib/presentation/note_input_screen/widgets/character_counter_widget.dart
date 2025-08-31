import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class CharacterCounterWidget extends StatelessWidget {
  final int characterCount;
  final int minCharacters;

  const CharacterCounterWidget({
    Key? key,
    required this.characterCount,
    this.minCharacters = 50,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool hasMinimumText = characterCount >= minCharacters;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 1.w, vertical: 1.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              hasMinimumText
                  ? 'Ready to process your notes!'
                  : 'Please enter at least $minCharacters characters',
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: hasMinimumText
                    ? AppTheme.getSuccessColor(isLight: true)
                    : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                fontWeight: hasMinimumText ? FontWeight.w500 : FontWeight.w400,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
          SizedBox(width: 2.w),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
            decoration: BoxDecoration(
              color: hasMinimumText
                  ? AppTheme.getSuccessColor(isLight: true)
                      .withValues(alpha: 0.1)
                  : AppTheme.lightTheme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(
                color: hasMinimumText
                    ? AppTheme.getSuccessColor(isLight: true)
                        .withValues(alpha: 0.3)
                    : AppTheme.lightTheme.colorScheme.outline
                        .withValues(alpha: 0.3),
                width: 1.0,
              ),
            ),
            child: Text(
              '$characterCount',
              style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                color: hasMinimumText
                    ? AppTheme.getSuccessColor(isLight: true)
                    : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
