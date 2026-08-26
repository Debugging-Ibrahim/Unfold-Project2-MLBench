import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'bindings/general_bindings.dart';
import 'features/auth/screens/sign_in_screen.dart';
import 'navigation_menu.dart';
import 'common/widgets/offline_banner.dart';
import 'features/onboarding/screens/onboarding_screen.dart';
import 'utils/constants/colors.dart';
import 'utils/local_storage/storage_utillity.dart';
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
      builder: (context, child) {
        return UOfflineBanner(child: child ?? const SizedBox.shrink());
      },
      home: const _AppLauncher(),
    );
  }
}

/// _AppLauncher: Decides startup route based on onboarding history and auth session.
class _AppLauncher extends StatelessWidget {
  const _AppLauncher();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UColors.background,
      body: FutureBuilder(
        future: _resolveStartRoute(),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(
              child: CircularProgressIndicator(color: UColors.brightSun),
            );
          }
          // Navigate to resolved route after frame completes
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Get.offAll(() => snapshot.data ?? const UOnboardingScreen());
          });
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Future<Widget> _resolveStartRoute() async {
    final storage = ULocalStorage.instance();

    // 1. Has onboarding been completed?
    final bool hasSeenOnboarding = storage.readData<bool>('has_seen_onboarding') ?? false;
    if (!hasSeenOnboarding) {
      await storage.writeData('has_seen_onboarding', true);
      return const UOnboardingScreen();
    }

    // 2. Is there an active Firebase Auth session?
    final User? currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null) {
      return const NavigationMenu();
    }

    // 3. Session expired — go to Sign In
    return const USignInScreen();
  }
}

