import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';

class UOnboardingProgressDots extends StatelessWidget {
  const UOnboardingProgressDots({
    super.key,
    required this.currentPage,
    this.totalDots = 3,
  });

  final int currentPage;
  final int totalDots;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalDots, (index) {
        final isActive = index == currentPage;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 4.0),
          height: 8.0,
          width: isActive ? 24.0 : 8.0,
          decoration: BoxDecoration(
            color: isActive ? UColors.brightSun : UColors.slateGray.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(4.0),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: UColors.brightSun.withValues(alpha: 0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
        );
      }),
    );
  }
}

typedef OnboardingProgressDots = UOnboardingProgressDots;
