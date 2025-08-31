import 'package:flutter/material.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/results_display_screen/results_display_screen.dart';
import '../presentation/loading_screen/loading_screen.dart';
import '../presentation/note_input_screen/note_input_screen.dart';
import '../presentation/landing_screen/landing_screen.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String splash = '/splash-screen';
  static const String resultsDisplay = '/results-display-screen';
  static const String loading = '/loading-screen';
  static const String noteInput = '/note-input-screen';
  static const String landing = '/landing-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    splash: (context) => const SplashScreen(),
    resultsDisplay: (context) => const ResultsDisplayScreen(),
    loading: (context) => const LoadingScreen(),
    noteInput: (context) => const NoteInputScreen(),
    landing: (context) => const LandingScreen(),
    // TODO: Add your other routes here
  };
}
