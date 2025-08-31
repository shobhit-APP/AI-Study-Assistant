import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class TextInputWidget extends StatelessWidget {
  final TextEditingController controller;
  final Function(String) onChanged;
  final bool isEnabled;

  const TextInputWidget({
    Key? key,
    required this.controller,
    required this.onChanged,
    required this.isEnabled,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: 35.h,
        maxHeight: 45.h,
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        enabled: isEnabled,
        maxLines: null,
        expands: true,
        textAlignVertical: TextAlignVertical.top,
        keyboardType: TextInputType.multiline,
        style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
          height: 1.5,
        ),
        decoration: InputDecoration(
          hintText:
              'Paste your lecture notes here...\n\nExample:\n• Introduction to Machine Learning\n• Types of algorithms: supervised, unsupervised\n• Applications in real world scenarios',
          hintStyle: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            height: 1.4,
          ),
          filled: true,
          fillColor: AppTheme.lightTheme.colorScheme.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide(
              color: AppTheme.lightTheme.colorScheme.outline,
              width: 1.5,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide(
              color: AppTheme.lightTheme.colorScheme.outline,
              width: 1.5,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide(
              color: AppTheme.lightTheme.colorScheme.primary,
              width: 2.0,
            ),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide(
              color: AppTheme.lightTheme.colorScheme.outline
                  .withValues(alpha: 0.5),
              width: 1.0,
            ),
          ),
          contentPadding: EdgeInsets.all(4.w),
        ),
      ),
    );
  }
}
