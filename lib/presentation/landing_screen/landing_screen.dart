import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import './widgets/app_title_widget.dart';
import './widgets/feature_highlights_widget.dart';
import './widgets/footer_info_widget.dart';
import './widgets/get_started_button_widget.dart';
import './widgets/hero_illustration_widget.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: AppTheme.createBackgroundGradient(isLight: true),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 6.w),
              child: Column(
                children: [
                  SizedBox(height: 4.h),

                  // App Title and Tagline
                  const AppTitleWidget(),

                  SizedBox(height: 4.h),

                  // Hero Illustration
                  const HeroIllustrationWidget(),

                  SizedBox(height: 5.h),

                  // Get Started Button
                  GetStartedButtonWidget(
                    onPressed: () {
                      Navigator.pushNamed(context, '/note-input-screen');
                    },
                  ),

                  SizedBox(height: 6.h),

                  // Feature Highlights
                  const FeatureHighlightsWidget(),

                  SizedBox(height: 6.h),

                  // Footer Information
                  const FooterInfoWidget(),

                  SizedBox(height: 3.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
