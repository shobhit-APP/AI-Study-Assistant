import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../services/ai_study_service.dart';
import './widgets/action_button_widget.dart';
import './widgets/character_counter_widget.dart';
import './widgets/progress_indicator_widget.dart';
import './widgets/text_input_widget.dart';

class NoteInputScreen extends StatefulWidget {
  const NoteInputScreen({Key? key}) : super(key: key);

  @override
  State<NoteInputScreen> createState() => _NoteInputScreenState();
}

class _NoteInputScreenState extends State<NoteInputScreen> {
  final TextEditingController _textController = TextEditingController();
  final FocusNode _textFocusNode = FocusNode();

  int _characterCount = 0;
  bool _isProcessing = false;
  String _processingType = '';

  static const int _minCharacters = 50;

  @override
  void initState() {
    super.initState();
    _textController.addListener(_updateCharacterCount);

    // Auto-focus the text field when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _textFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _textController.removeListener(_updateCharacterCount);
    _textController.dispose();
    _textFocusNode.dispose();
    super.dispose();
  }

  void _updateCharacterCount() {
    setState(() {
      _characterCount = _textController.text.length;
    });
  }

  bool get _hasMinimumText => _characterCount >= _minCharacters;

  Future<void> _processNotes(String type) async {
    if (!_hasMinimumText || _isProcessing) return;

    // Provide haptic feedback
    HapticFeedback.mediumImpact();

    setState(() {
      _isProcessing = true;
      _processingType = type;
    });

    try {
      final aiService = AIStudyService();
      Map<String, dynamic> resultData = {
        'type': type,
        'content': _textController.text,
        'timestamp': DateTime.now().toIso8601String(),
      };

      // Generate content based on type using Gemini API
      switch (type) {
        case 'summary':
          final summaryPoints =
              await aiService.generateSummary(_textController.text);
          resultData['summaryPoints'] = summaryPoints;
          break;
        case 'mcq':
          final mcqData = await aiService.generateMCQs(_textController.text);
          resultData['mcqData'] = mcqData;
          break;
        case 'qa':
          final qaData = await aiService.generateQA(_textController.text);
          resultData['qaData'] = qaData;
          break;
      }

      // Navigate to results screen with the processed data
      if (mounted) {
        Navigator.pushNamed(
          context,
          '/results-display-screen',
          arguments: resultData,
        );
      }
    } catch (e) {
      // Handle API errors gracefully
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Failed to generate content. Please check your connection and try again.',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onError,
              ),
            ),
            backgroundColor: AppTheme.lightTheme.colorScheme.error,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            action: SnackBarAction(
              label: 'Retry',
              textColor: AppTheme.lightTheme.colorScheme.onError,
              onPressed: () => _processNotes(type),
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isProcessing = false;
          _processingType = '';
        });
      }
    }
  }

  void _clearText() {
    HapticFeedback.lightImpact();
    _textController.clear();
    _textFocusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: Container(
        decoration: BoxDecoration(
          gradient: AppTheme.createBackgroundGradient(isLight: true),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header with back button and title
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        HapticFeedback.lightImpact();
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 10.w,
                        height: 10.w,
                        decoration: BoxDecoration(
                          color: AppTheme.lightTheme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(8.0),
                          border: Border.all(
                            color: AppTheme.lightTheme.colorScheme.outline
                                .withValues(alpha: 0.3),
                            width: 1.0,
                          ),
                        ),
                        child: Center(
                          child: CustomIconWidget(
                            iconName: 'arrow_back',
                            color: AppTheme.lightTheme.colorScheme.onSurface,
                            size: 5.w,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Input Your Notes',
                            style: AppTheme.lightTheme.textTheme.headlineSmall
                                ?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppTheme.lightTheme.colorScheme.onSurface,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                          SizedBox(height: 0.5.h),
                          Text(
                            'Paste your lecture notes to get started',
                            style: AppTheme.lightTheme.textTheme.bodyMedium
                                ?.copyWith(
                              color: AppTheme
                                  .lightTheme.colorScheme.onSurfaceVariant,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ],
                      ),
                    ),
                    if (_characterCount > 0)
                      GestureDetector(
                        onTap: _clearText,
                        child: Container(
                          width: 10.w,
                          height: 10.w,
                          decoration: BoxDecoration(
                            color:
                                AppTheme.lightTheme.colorScheme.errorContainer,
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: Center(
                            child: CustomIconWidget(
                              iconName: 'clear',
                              color: AppTheme
                                  .lightTheme.colorScheme.onErrorContainer,
                              size: 5.w,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // Progress indicator
              ProgressIndicatorWidget(
                currentStep: 1,
                totalSteps: 3,
              ),

              SizedBox(height: 2.h),

              // Main content area
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Text input field
                      TextInputWidget(
                        controller: _textController,
                        onChanged: (value) => _updateCharacterCount(),
                        isEnabled: !_isProcessing,
                      ),

                      SizedBox(height: 1.h),

                      // Character counter
                      CharacterCounterWidget(
                        characterCount: _characterCount,
                        minCharacters: _minCharacters,
                      ),

                      SizedBox(height: 3.h),

                      // Action buttons
                      Column(
                        children: [
                          ActionButtonWidget(
                            title: 'Summarize Notes',
                            iconName: 'format_list_bulleted',
                            isEnabled: _hasMinimumText,
                            isLoading:
                                _isProcessing && _processingType == 'summary',
                            onPressed: () => _processNotes('summary'),
                          ),
                          SizedBox(height: 2.h),
                          ActionButtonWidget(
                            title: 'Generate MCQs',
                            iconName: 'quiz',
                            isEnabled: _hasMinimumText,
                            isLoading:
                                _isProcessing && _processingType == 'mcq',
                            onPressed: () => _processNotes('mcq'),
                          ),
                          SizedBox(height: 2.h),
                          ActionButtonWidget(
                            title: 'Generate Q&A',
                            iconName: 'help_outline',
                            isEnabled: _hasMinimumText,
                            isLoading: _isProcessing && _processingType == 'qa',
                            onPressed: () => _processNotes('qa'),
                          ),
                        ],
                      ),

                      SizedBox(height: 4.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
