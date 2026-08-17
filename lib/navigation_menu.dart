import 'package:flutter/material.dart';
import 'features/navigation/screens/main_shell.dart';
export 'features/navigation/controllers/nav_controller.dart';
export 'features/navigation/screens/main_shell.dart';

/// Legacy navigation entrypoint aliasing to MainShell
class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainShell();
  }
}
