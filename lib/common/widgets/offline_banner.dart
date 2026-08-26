import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../utils/constants/colors.dart';
import '../../utils/helpers/network_manager.dart';

/// UOfflineBanner: Global reactive banner showing offline status across all app screens.
class UOfflineBanner extends StatelessWidget {
  const UOfflineBanner({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // App-wide top offline banner
        Obx(() {
          final isConnected = UNetworkManager.instance.isConnected.value;
          if (isConnected) return const SizedBox.shrink();

          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            color: UColors.surfaceElevated,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top > 0 ? MediaQuery.of(context).padding.top + 4 : 8,
              bottom: 8,
              left: 16,
              right: 16,
            ),
            child: Material(
              color: Colors.transparent,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: UColors.warmCoral.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Iconsax.wifi_square,
                      color: UColors.warmCoral,
                      size: 14,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "You're offline. Viewing cached content.",
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 12.0,
                      fontWeight: FontWeight.w600,
                      color: UColors.softWhite,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),

        // Main screen body
        Expanded(child: child),
      ],
    );
  }
}
