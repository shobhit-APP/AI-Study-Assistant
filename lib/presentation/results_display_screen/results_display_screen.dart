import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../services/ai_study_service.dart';
import './widgets/empty_state_widget.dart';
import './widgets/error_state_widget.dart';
import './widgets/mcq_card_widget.dart';
import './widgets/qa_card_widget.dart';
import './widgets/summary_card_widget.dart';

class ResultsDisplayScreen extends StatefulWidget {
  const ResultsDisplayScreen({Key? key}) : super(key: key);

  @override
  State<ResultsDisplayScreen> createState() => _ResultsDisplayScreenState();
}

class _ResultsDisplayScreenState extends State<ResultsDisplayScreen> {
  String contentType = 'Summary';
  bool isLoading = false;
  bool hasError = false;
  String errorMessage = '';
  String originalContent = '';

  // Real data from Gemini API
  List<String> summaryPoints = [];
  List<Map<String, dynamic>> mcqData = [];
  List<Map<String, dynamic>> qaData = [];

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  void _loadInitialData() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      if (args != null) {
        setState(() {
          contentType = _getContentTypeFromArgs(args['type'] ?? 'summary');
          originalContent = args['content'] ?? '';

          // Load the generated data
          if (args['summaryPoints'] != null) {
            summaryPoints = List<String>.from(args['summaryPoints']);
          }
          if (args['mcqData'] != null) {
            mcqData = List<Map<String, dynamic>>.from(args['mcqData']);
          }
          if (args['qaData'] != null) {
            qaData = List<Map<String, dynamic>>.from(args['qaData']);
          }
        });
      }
    });
  }

  String _getContentTypeFromArgs(String type) {
    switch (type) {
      case 'summary':
        return 'Summary';
      case 'mcq':
        return 'MCQs';
      case 'qa':
        return 'Q&A';
      default:
        return 'Summary';
    }
  }

  void _shareContent() {
    String shareText = '';

    switch (contentType) {
      case 'Summary':
        shareText =
            'Study Summary:\n\n${summaryPoints.map((point) => '• $point').join('\n\n')}';
        break;
      case 'MCQs':
        shareText = 'Study MCQs:\n\n';
        for (int i = 0; i < mcqData.length; i++) {
          final mcq = mcqData[i];
          shareText += 'Q${i + 1}: ${mcq['question']}\n';
          final options = (mcq['options'] as List).cast<String>();
          for (int j = 0; j < options.length; j++) {
            shareText += '${String.fromCharCode(65 + j)}. ${options[j]}\n';
          }
          shareText += 'Answer: ${mcq['correctAnswer']}\n\n';
        }
        break;
      case 'Q&A':
        shareText = 'Study Q&A:\n\n';
        for (int i = 0; i < qaData.length; i++) {
          final qa = qaData[i];
          shareText += 'Q${i + 1}: ${qa['question']}\n';
          shareText += 'A: ${qa['answer']}\n\n';
        }
        break;
    }

    Clipboard.setData(ClipboardData(text: shareText));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$contentType content copied to clipboard'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _refreshContent() async {
    if (originalContent.isEmpty) return;

    setState(() {
      isLoading = true;
      hasError = false;
    });

    try {
      final aiService = AIStudyService();

      switch (contentType) {
        case 'Summary':
          final newSummaryPoints =
              await aiService.generateSummary(originalContent);
          setState(() {
            summaryPoints = newSummaryPoints;
          });
          break;
        case 'MCQs':
          final newMcqData = await aiService.generateMCQs(originalContent);
          setState(() {
            mcqData = newMcqData;
          });
          break;
        case 'Q&A':
          final newQaData = await aiService.generateQA(originalContent);
          setState(() {
            qaData = newQaData;
          });
          break;
      }
    } catch (e) {
      setState(() {
        hasError = true;
        errorMessage =
            'Failed to generate new content. Please check your internet connection and try again.';
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void _retryGeneration() {
    _refreshContent();
  }

  void _goBack() {
    Navigator.pop(context);
  }

  Widget _buildContent() {
    if (isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              color: AppTheme.lightTheme.colorScheme.primary,
            ),
            SizedBox(height: 2.h),
            Text(
              'Generating new content...',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.outline,
              ),
            ),
          ],
        ),
      );
    }

    if (hasError) {
      return ErrorStateWidget(
        title: 'Generation Failed',
        subtitle: errorMessage,
        onRetry: _retryGeneration,
        onGoBack: _goBack,
      );
    }

    switch (contentType) {
      case 'Summary':
        if (summaryPoints.isEmpty) {
          return EmptyStateWidget(
            title: 'No Summary Available',
            subtitle:
                'We couldn\'t generate a summary from your notes. Please try with different content.',
            iconName: 'description',
            onRetry: _retryGeneration,
          );
        }
        return ListView.builder(
          padding: EdgeInsets.only(bottom: 10.h),
          itemCount: 1,
          itemBuilder: (context, index) {
            return SummaryCardWidget(
              summaryPoints: summaryPoints,
              onShare: _shareContent,
            );
          },
        );

      case 'MCQs':
        if (mcqData.isEmpty) {
          return EmptyStateWidget(
            title: 'No MCQs Available',
            subtitle:
                'We couldn\'t generate multiple choice questions from your notes. Please try with different content.',
            iconName: 'quiz',
            onRetry: _retryGeneration,
          );
        }
        return ListView.builder(
          padding: EdgeInsets.only(bottom: 10.h),
          itemCount: mcqData.length,
          itemBuilder: (context, index) {
            return McqCardWidget(
              mcqData: mcqData[index],
              onShare: _shareContent,
            );
          },
        );

      case 'Q&A':
        if (qaData.isEmpty) {
          return EmptyStateWidget(
            title: 'No Q&A Available',
            subtitle:
                'We couldn\'t generate questions and answers from your notes. Please try with different content.',
            iconName: 'help_outline',
            onRetry: _retryGeneration,
          );
        }
        return ListView.builder(
          padding: EdgeInsets.only(bottom: 10.h),
          itemCount: qaData.length,
          itemBuilder: (context, index) {
            return QaCardWidget(
              qaData: qaData[index],
              onShare: _shareContent,
            );
          },
        );

      default:
        return EmptyStateWidget(
          title: 'Unknown Content Type',
          subtitle: 'The requested content type is not supported.',
          iconName: 'error_outline',
          onRetry: _goBack,
        );
    }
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
              // Header
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.surface
                      .withValues(alpha: 0.9),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.getShadowColor(isLight: true),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: _goBack,
                      child: Container(
                        padding: EdgeInsets.all(2.w),
                        decoration: BoxDecoration(
                          color: AppTheme.lightTheme.colorScheme.primary
                              .withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: CustomIconWidget(
                          iconName: 'arrow_back',
                          color: AppTheme.lightTheme.colorScheme.primary,
                          size: 24,
                        ),
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            contentType,
                            style: AppTheme.lightTheme.textTheme.titleLarge
                                ?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppTheme.lightTheme.colorScheme.onSurface,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            'AI-generated study materials',
                            style: AppTheme.lightTheme.textTheme.bodySmall
                                ?.copyWith(
                              color: AppTheme.lightTheme.colorScheme.outline,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: _shareContent,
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
                          size: 24,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Content
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _refreshContent,
                  color: AppTheme.lightTheme.colorScheme.primary,
                  child: _buildContent(),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: !isLoading && !hasError
          ? FloatingActionButton.extended(
              onPressed: _refreshContent,
              backgroundColor: AppTheme.lightTheme.colorScheme.primary,
              foregroundColor: Colors.white,
              icon: CustomIconWidget(
                iconName: 'refresh',
                color: Colors.white,
                size: 20,
              ),
              label: Text(
                'Regenerate',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                ),
              ),
            )
          : null,
    );
  }
}
