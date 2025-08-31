import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import './widgets/cancel_button_widget.dart';
import './widgets/loading_progress_widget.dart';
import './widgets/retry_options_widget.dart';
import './widgets/time_indicator_widget.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({Key? key}) : super(key: key);

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>
    with TickerProviderStateMixin {
  late Timer _messageTimer;
  late Timer _progressTimer;
  late Timer _timeoutTimer;
  late AnimationController _backgroundController;
  late Animation<double> _backgroundAnimation;

  int _currentMessageIndex = 0;
  int _elapsedSeconds = 0;
  double _progress = 0.0;
  bool _hasTimedOut = false;
  bool _isDisposed = false;

  final List<String> _loadingMessages = [
    'Analyzing your notes...',
    'Processing content with AI...',
    'Generating summaries...',
    'Creating questions...',
    'Organizing results...',
    'Almost ready...',
  ];

  final int _estimatedTotalSeconds = 30;
  final int _timeoutSeconds = 60;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startLoadingProcess();
  }

  void _initializeAnimations() {
    _backgroundController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _backgroundAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _backgroundController,
      curve: Curves.easeInOut,
    ));

    _backgroundController.repeat(reverse: true);
  }

  void _startLoadingProcess() {
    // Message rotation timer
    _messageTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (!_isDisposed && mounted) {
        setState(() {
          _currentMessageIndex =
              (_currentMessageIndex + 1) % _loadingMessages.length;
        });
      }
    });

    // Progress update timer
    _progressTimer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      if (!_isDisposed && mounted) {
        setState(() {
          _elapsedSeconds = timer.tick ~/ 2; // Convert to seconds
          _progress =
              (_elapsedSeconds / _estimatedTotalSeconds).clamp(0.0, 0.95);
        });
      }
    });

    // Timeout timer
    _timeoutTimer = Timer(Duration(seconds: _timeoutSeconds), () {
      if (!_isDisposed && mounted && !_hasTimedOut) {
        setState(() {
          _hasTimedOut = true;
        });
        _stopTimers();

        // Provide haptic feedback on timeout
        HapticFeedback.lightImpact();
      }
    });
  }

  void _stopTimers() {
    _messageTimer.cancel();
    _progressTimer.cancel();
    _timeoutTimer.cancel();
  }

  void _handleCancel() {
    _stopTimers();
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/note-input-screen');
    }
  }

  void _handleRetry() {
    setState(() {
      _hasTimedOut = false;
      _currentMessageIndex = 0;
      _elapsedSeconds = 0;
      _progress = 0.0;
    });
    _startLoadingProcess();
  }

  void _handleGoBack() {
    _stopTimers();
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/note-input-screen');
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    _stopTimers();
    _backgroundController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AnimatedBuilder(
        animation: _backgroundAnimation,
        builder: (context, child) {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [
                        AppTheme.gradientStartDark.withValues(
                            alpha: 0.8 + (_backgroundAnimation.value * 0.2)),
                        AppTheme.gradientEndDark.withValues(
                            alpha: 0.9 + (_backgroundAnimation.value * 0.1)),
                      ]
                    : [
                        AppTheme.gradientStartLight.withValues(
                            alpha: 0.8 + (_backgroundAnimation.value * 0.2)),
                        AppTheme.gradientEndLight.withValues(
                            alpha: 0.9 + (_backgroundAnimation.value * 0.1)),
                      ],
                stops: const [0.0, 1.0],
              ),
            ),
            child: SafeArea(
              child: _hasTimedOut
                  ? _buildTimeoutContent()
                  : _buildLoadingContent(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLoadingContent() {
    return Stack(
      children: [
        // Main Loading Content
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App Logo/Title
              Text(
                'AI Study Assistant',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppTheme.textHighEmphasisDark
                          : AppTheme.textHighEmphasisLight,
                      fontWeight: FontWeight.w600,
                    ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 6.h),

              // Loading Progress Widget
              LoadingProgressWidget(
                currentMessage: _loadingMessages[_currentMessageIndex],
                progress: _progress,
              ),

              SizedBox(height: 4.h),

              // Time Indicator
              TimeIndicatorWidget(
                elapsedSeconds: _elapsedSeconds,
                estimatedTotalSeconds: _estimatedTotalSeconds,
              ),
            ],
          ),
        ),

        // Cancel Button
        CancelButtonWidget(
          onCancel: _handleCancel,
        ),
      ],
    );
  }

  Widget _buildTimeoutContent() {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 4.h),
        child: RetryOptionsWidget(
          onRetry: _handleRetry,
          onGoBack: _handleGoBack,
        ),
      ),
    );
  }
}
