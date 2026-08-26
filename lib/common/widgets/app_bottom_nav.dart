import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';
import '../../utils/constants/colors.dart';

/// Data class representing a single tab item in the floating navbar
class UNavItemData {
  final IconData icon;
  final IconData activeIcon;

  const UNavItemData({
    required this.icon,
    required this.activeIcon,
  });
}

/// Floating, Glassmorphic Bottom Navigation Bar matching reference design:
/// Balanced ~300px centered floating pill, 4 pure-icon tabs (no text expansion),
/// and Bright Sun active icon pod.
class UAppBottomNav extends StatelessWidget {
  const UAppBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onTabSelected;

  static const List<UNavItemData> navItems = [
    UNavItemData(
      icon: Iconsax.home,
      activeIcon: Iconsax.home_15,
    ),
    UNavItemData(
      icon: Iconsax.search_normal,
      activeIcon: Iconsax.search_normal_1,
    ),
    UNavItemData(
      icon: Iconsax.grid_5,
      activeIcon: Iconsax.element_4,
    ),
    UNavItemData(
      icon: Iconsax.user,
      activeIcon: Iconsax.user_square,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    final double bottomMargin = bottomInset > 0 ? bottomInset + 8.0 : 20.0;

    return Positioned(
      left: 0,
      right: 0,
      bottom: bottomMargin,
      child: Center(
        child: Container(
          width: 300.0, // Balanced floating width matching reference mockup
          height: 64.0,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 24.0,
                spreadRadius: 2.0,
                offset: const Offset(0, 8),
              ),
              BoxShadow(
                color: UColors.brightSun.withValues(alpha: 0.08),
                blurRadius: 16.0,
                spreadRadius: -2.0,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32.0),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 18.0, sigmaY: 18.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 7.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32.0),
                  color: UColors.background.withValues(alpha: 0.85), // Big Stone #141D38
                  border: Border.all(
                    color: UColors.softWhite.withValues(alpha: 0.15),
                    width: 1.2,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(navItems.length, (index) {
                    final item = navItems[index];
                    final isSelected = index == selectedIndex;

                    return GestureDetector(
                      onTap: () {
                        HapticFeedback.selectionClick();
                        onTabSelected(index);
                      },
                      behavior: HitTestBehavior.opaque,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        width: isSelected ? 62.0 : 50.0,
                        height: 48.0,
                        decoration: BoxDecoration(
                          color: isSelected ? UColors.brightSun : Colors.transparent,
                          borderRadius: BorderRadius.circular(24.0),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: UColors.brightSun.withValues(alpha: 0.4),
                                    blurRadius: 12.0,
                                    offset: const Offset(0, 3),
                                  ),
                                ]
                              : null,
                        ),
                        child: Center(
                          child: Icon(
                            isSelected ? item.activeIcon : item.icon,
                            size: isSelected ? 24.0 : 22.0,
                            color: isSelected ? UColors.background : UColors.coolGray,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

typedef AppBottomNav = UAppBottomNav;
