import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'bindings/general_bindings.dart';
import 'features/onboarding/screens/onboarding_screen.dart';
import 'utils/theme/theme.dart';

/// App root widget setting up single dark theme, navigation, and initial routes
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    // Expand Flutter image cache capacity so images remain cached across tabs
    PaintingBinding.instance.imageCache.maximumSizeBytes = 100 * 1024 * 1024; // 100 MB cache
    PaintingBinding.instance.imageCache.maximumSize = 1000;

    return GetMaterialApp(
      title: 'UnFold',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: UAppTheme.darkTheme,
      darkTheme: UAppTheme.darkTheme,
      initialBinding: GeneralBindings(),
      home: const OnboardingScreen(),
    );
  }
}
