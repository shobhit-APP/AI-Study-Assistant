import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class FooterInfoWidget extends StatelessWidget {
  const FooterInfoWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Version 1.0.0',
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurface
                    .withValues(alpha: 0.5),
                fontSize: 10.sp,
              ),
            ),
            SizedBox(width: 4.w),
            Container(
              width: 1,
              height: 2.h,
              color: AppTheme.lightTheme.colorScheme.outline
                  .withValues(alpha: 0.3),
            ),
            SizedBox(width: 4.w),
            GestureDetector(
              onTap: () {
                // Handle support link tap
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Support: support@aistudyassistant.com'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: Text(
                'Support',
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                  fontSize: 10.sp,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 1.h),
        Text(
          'Powered by AI • Designed for Students',
          style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurface
                .withValues(alpha: 0.4),
            fontSize: 9.sp,
            fontStyle: FontStyle.italic,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
