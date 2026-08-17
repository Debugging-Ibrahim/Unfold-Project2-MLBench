import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'features/onboarding/screens/onboarding_screen.dart';
import 'utils/theme/theme.dart';

/// App root widget setting up single dark theme, navigation, and initial routes
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'UnFold',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: UAppTheme.darkTheme,
      darkTheme: UAppTheme.darkTheme,
      home: const OnboardingScreen(),
    );
  }
}
