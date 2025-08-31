import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoAnimationController;
  late AnimationController _progressAnimationController;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoFadeAnimation;
  late Animation<double> _progressAnimation;

  bool _showRetryOption = false;
  bool _isInitializing = true;
  String _initializationStatus = 'Initializing AI services...';

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startInitialization();
  }

  void _setupAnimations() {
    // Logo animation controller
    _logoAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Progress animation controller
    _progressAnimationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    // Logo scale animation
    _logoScaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: Curves.elasticOut,
    ));

    // Logo fade animation
    _logoFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
    ));

    // Progress animation
    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _progressAnimationController,
      curve: Curves.easeInOut,
    ));

    // Start logo animation
    _logoAnimationController.forward();
  }

  Future<void> _startInitialization() async {
    try {
      // Start progress animation
      _progressAnimationController.forward();

      // Simulate initialization steps with realistic timing
      await _initializeGeminiAPI();
      await _loadUserPreferences();
      await _checkNetworkConnectivity();
      await _prepareTextProcessing();

      // Navigate to landing screen after successful initialization
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/landing-screen');
      }
    } catch (e) {
      // Handle initialization errors
      if (mounted) {
        setState(() {
          _isInitializing = false;
          _showRetryOption = true;
          _initializationStatus = 'Setup guidance needed';
        });
        _showSetupGuidanceModal();
      }
    }
  }

  Future<void> _initializeGeminiAPI() async {
    setState(() {
      _initializationStatus = 'Configuring AI services...';
    });

    // Simulate API configuration
    await Future.delayed(const Duration(milliseconds: 800));

    // Check for API configuration (placeholder check)
    final bool hasApiKey = _checkApiConfiguration();
    if (!hasApiKey) {
      throw Exception('API configuration required');
    }
  }

  Future<void> _loadUserPreferences() async {
    setState(() {
      _initializationStatus = 'Loading preferences...';
    });

    await Future.delayed(const Duration(milliseconds: 600));
  }

  Future<void> _checkNetworkConnectivity() async {
    setState(() {
      _initializationStatus = 'Checking connectivity...';
    });

    await Future.delayed(const Duration(milliseconds: 500));

    // Simulate network check timeout
    final bool hasConnection = await _performNetworkCheck();
    if (!hasConnection) {
      throw Exception('Network connectivity required');
    }
  }

  Future<void> _prepareTextProcessing() async {
    setState(() {
      _initializationStatus = 'Preparing text processing...';
    });

    await Future.delayed(const Duration(milliseconds: 700));
  }

  bool _checkApiConfiguration() {
    // Placeholder API configuration check
    // In real implementation, this would check for actual API keys
    return true; // Simulate successful configuration
  }

  Future<bool> _performNetworkCheck() async {
    // Simulate network connectivity check
    await Future.delayed(const Duration(milliseconds: 300));
    return true; // Simulate successful connection
  }

  void _showSetupGuidanceModal() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppTheme.lightTheme.colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            'Setup Required',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'To use AI Study Assistant, please ensure:',
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurface,
                ),
              ),
              SizedBox(height: 2.h),
              _buildSetupItem('• Internet connection is available'),
              _buildSetupItem('• Gemini API is properly configured'),
              _buildSetupItem('• App permissions are granted'),
              SizedBox(height: 2.h),
              Text(
                'Please check your settings and try again.',
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _retryInitialization();
              },
              child: Text(
                'Retry',
                style: TextStyle(
                  color: AppTheme.lightTheme.colorScheme.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.pushReplacementNamed(context, '/landing-screen');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.lightTheme.colorScheme.primary,
                foregroundColor: AppTheme.lightTheme.colorScheme.onPrimary,
              ),
              child: const Text('Continue'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSetupItem(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 0.5.h),
      child: Text(
        text,
        style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
          color: AppTheme.lightTheme.colorScheme.onSurface,
        ),
      ),
    );
  }

  void _retryInitialization() {
    setState(() {
      _showRetryOption = false;
      _isInitializing = true;
      _initializationStatus = 'Retrying initialization...';
    });

    // Reset animations
    _progressAnimationController.reset();
    _startInitialization();
  }

  @override
  void dispose() {
    _logoAnimationController.dispose();
    _progressAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: AppTheme.createBackgroundGradient(isLight: true),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Spacer to push content to center
              const Spacer(flex: 2),

              // App Logo with Animation
              AnimatedBuilder(
                animation: _logoAnimationController,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _logoScaleAnimation.value,
                    child: Opacity(
                      opacity: _logoFadeAnimation.value,
                      child: _buildAppLogo(),
                    ),
                  );
                },
              ),

              SizedBox(height: 4.h),

              // App Title
              AnimatedBuilder(
                animation: _logoAnimationController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _logoFadeAnimation.value,
                    child: Text(
                      'AI Study Assistant',
                      style: AppTheme.lightTheme.textTheme.headlineMedium
                          ?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.primary,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  );
                },
              ),

              SizedBox(height: 1.h),

              // Tagline
              AnimatedBuilder(
                animation: _logoAnimationController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _logoFadeAnimation.value * 0.8,
                    child: Text(
                      'Transform your notes into knowledge',
                      style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  );
                },
              ),

              SizedBox(height: 6.h),

              // Progress Indicator Section
              _buildProgressSection(),

              // Spacer to balance layout
              const Spacer(flex: 2),

              // Retry Option (if needed)
              if (_showRetryOption) _buildRetrySection(),

              SizedBox(height: 4.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppLogo() {
    return Container(
      width: 20.w,
      height: 20.w,
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.primary,
        borderRadius: BorderRadius.circular(4.w),
        boxShadow: [
          BoxShadow(
            color: AppTheme.getShadowColor(isLight: true),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Center(
        child: CustomIconWidget(
          iconName: 'school',
          color: AppTheme.lightTheme.colorScheme.onPrimary,
          size: 10.w,
        ),
      ),
    );
  }

  Widget _buildProgressSection() {
    return Column(
      children: [
        // Progress Indicator
        SizedBox(
          width: 8.w,
          height: 8.w,
          child: _isInitializing
              ? AnimatedBuilder(
                  animation: _progressAnimationController,
                  builder: (context, child) {
                    return CircularProgressIndicator(
                      value: _progressAnimation.value,
                      strokeWidth: 3,
                      backgroundColor: AppTheme.lightTheme.colorScheme.outline
                          .withValues(alpha: 0.3),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppTheme.lightTheme.colorScheme.primary,
                      ),
                    );
                  },
                )
              : CustomIconWidget(
                  iconName: 'error_outline',
                  color: AppTheme.getWarningColor(isLight: true),
                  size: 8.w,
                ),
        ),

        SizedBox(height: 2.h),

        // Status Text
        Text(
          _initializationStatus,
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildRetrySection() {
    return Column(
      children: [
        Text(
          'Initialization failed after 5 seconds',
          style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
            color: AppTheme.getWarningColor(isLight: true),
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 2.h),
        ElevatedButton.icon(
          onPressed: _retryInitialization,
          icon: CustomIconWidget(
            iconName: 'refresh',
            color: AppTheme.lightTheme.colorScheme.onPrimary,
            size: 5.w,
          ),
          label: Text(
            'Retry Setup',
            style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.lightTheme.colorScheme.primary,
            foregroundColor: AppTheme.lightTheme.colorScheme.onPrimary,
            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.5.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(2.w),
            ),
            elevation: 4,
          ),
        ),
      ],
    );
  }
}
