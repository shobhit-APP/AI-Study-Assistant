import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class McqCardWidget extends StatefulWidget {
  final Map<String, dynamic> mcqData;
  final VoidCallback? onShare;
  final VoidCallback? onCopy;

  const McqCardWidget({
    Key? key,
    required this.mcqData,
    this.onShare,
    this.onCopy,
  }) : super(key: key);

  @override
  State<McqCardWidget> createState() => _McqCardWidgetState();
}

class _McqCardWidgetState extends State<McqCardWidget> {
  int? selectedOption;
  bool showAnswer = false;

  void _copyToClipboard(BuildContext context) {
    final question = widget.mcqData['question'] as String? ?? '';
    final options = (widget.mcqData['options'] as List?)?.cast<String>() ?? [];
    final correctAnswer = widget.mcqData['correctAnswer'] as String? ?? '';

    String mcqText = 'Question: $question\n\n';
    for (int i = 0; i < options.length; i++) {
      mcqText += '${String.fromCharCode(65 + i)}. ${options[i]}\n';
    }
    mcqText += '\nCorrect Answer: $correctAnswer';

    Clipboard.setData(ClipboardData(text: mcqText));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('MCQ copied to clipboard'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final question =
        widget.mcqData['question'] as String? ?? 'No question available';
    final options = (widget.mcqData['options'] as List?)?.cast<String>() ?? [];
    final correctAnswer = widget.mcqData['correctAnswer'] as String? ?? '';
    final explanation = widget.mcqData['explanation'] as String? ?? '';

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'Multiple Choice Question',
                    style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.lightTheme.colorScheme.primary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: () => _copyToClipboard(context),
                      child: Container(
                        padding: EdgeInsets.all(2.w),
                        decoration: BoxDecoration(
                          color: AppTheme.lightTheme.colorScheme.primary
                              .withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: CustomIconWidget(
                          iconName: 'content_copy',
                          color: AppTheme.lightTheme.colorScheme.primary,
                          size: 20,
                        ),
                      ),
                    ),
                    SizedBox(width: 2.w),
                    GestureDetector(
                      onTap: widget.onShare,
                      child: Container(
                        padding: EdgeInsets.all(2.w),
                        decoration: BoxDecoration(
                          color: AppTheme.lightTheme.colorScheme.primary
                              .withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: CustomIconWidget(
                          iconName: 'share',
                          color: AppTheme.lightTheme.colorScheme.primary,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 2.h),
            Text(
              question,
              style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                height: 1.5,
              ),
            ),
            SizedBox(height: 2.h),
            options.isEmpty
                ? Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 4.h),
                    child: Column(
                      children: [
                        CustomIconWidget(
                          iconName: 'quiz',
                          color: AppTheme.lightTheme.colorScheme.outline,
                          size: 48,
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          'No options available',
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            color: AppTheme.lightTheme.colorScheme.outline,
                          ),
                        ),
                      ],
                    ),
                  )
                : Column(
                    children: options.asMap().entries.map((entry) {
                      final index = entry.key;
                      final option = entry.value;
                      final isSelected = selectedOption == index;
                      final isCorrect = option == correctAnswer;

                      Color? backgroundColor;
                      Color? borderColor;
                      Color? textColor;

                      if (showAnswer) {
                        if (isCorrect) {
                          backgroundColor =
                              AppTheme.getSuccessColor(isLight: true)
                                  .withValues(alpha: 0.1);
                          borderColor = AppTheme.getSuccessColor(isLight: true);
                          textColor = AppTheme.getSuccessColor(isLight: true);
                        } else if (isSelected && !isCorrect) {
                          backgroundColor = AppTheme
                              .lightTheme.colorScheme.error
                              .withValues(alpha: 0.1);
                          borderColor = AppTheme.lightTheme.colorScheme.error;
                          textColor = AppTheme.lightTheme.colorScheme.error;
                        }
                      } else if (isSelected) {
                        backgroundColor = AppTheme
                            .lightTheme.colorScheme.primary
                            .withValues(alpha: 0.1);
                        borderColor = AppTheme.lightTheme.colorScheme.primary;
                        textColor = AppTheme.lightTheme.colorScheme.primary;
                      }

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedOption = index;
                          });
                        },
                        child: Container(
                          width: double.infinity,
                          margin: EdgeInsets.only(bottom: 1.h),
                          padding: EdgeInsets.all(3.w),
                          decoration: BoxDecoration(
                            color: backgroundColor ?? Colors.transparent,
                            border: Border.all(
                              color: borderColor ??
                                  AppTheme.lightTheme.colorScheme.outline,
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: borderColor ??
                                        AppTheme.lightTheme.colorScheme.outline,
                                    width: 2,
                                  ),
                                  color: isSelected
                                      ? (borderColor ??
                                          AppTheme
                                              .lightTheme.colorScheme.primary)
                                      : Colors.transparent,
                                ),
                                child: isSelected
                                    ? Center(
                                        child: Container(
                                          width: 8,
                                          height: 8,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.white,
                                          ),
                                        ),
                                      )
                                    : null,
                              ),
                              SizedBox(width: 3.w),
                              Text(
                                '${String.fromCharCode(65 + index)}.',
                                style: AppTheme.lightTheme.textTheme.bodyMedium
                                    ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: textColor,
                                ),
                              ),
                              SizedBox(width: 2.w),
                              Expanded(
                                child: Text(
                                  option,
                                  style: AppTheme
                                      .lightTheme.textTheme.bodyMedium
                                      ?.copyWith(
                                    color: textColor,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                              if (showAnswer && isCorrect)
                                CustomIconWidget(
                                  iconName: 'check_circle',
                                  color:
                                      AppTheme.getSuccessColor(isLight: true),
                                  size: 20,
                                ),
                              if (showAnswer && isSelected && !isCorrect)
                                CustomIconWidget(
                                  iconName: 'cancel',
                                  color: AppTheme.lightTheme.colorScheme.error,
                                  size: 20,
                                ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
            if (options.isNotEmpty) ...[
              SizedBox(height: 2.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: selectedOption != null
                      ? () {
                          setState(() {
                            showAnswer = !showAnswer;
                          });
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 1.5.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    showAnswer ? 'Hide Answer' : 'Show Answer',
                    style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
            if (showAnswer && explanation.isNotEmpty) ...[
              SizedBox(height: 2.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(3.w),
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppTheme.lightTheme.colorScheme.outline
                        .withValues(alpha: 0.5),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Explanation:',
                      style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.lightTheme.colorScheme.primary,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      explanation,
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
