import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/interests.dart';

/// UInterestTile: Selectable interest chip widget for Signup Step 2.
class UInterestTile extends StatelessWidget {
  const UInterestTile({
    super.key,
    required this.item,
    required this.isSelected,
    required this.isDisabled,
    required this.onTap,
  });

  final UInterestItem item;
  final bool isSelected;
  final bool isDisabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: isDisabled ? 0.45 : 1.0,
      child: GestureDetector(
        onTap: isDisabled ? null : onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          height: 48.0,
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
          decoration: BoxDecoration(
            color: isSelected ? UColors.brightSun : UColors.surface, // Bright Sun vs Blue Slate #222D49
            borderRadius: BorderRadius.circular(16.0),
            // NO OUTLINE / NO BORDER per reference design
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: UColors.brightSun.withValues(alpha: 0.35),
                      blurRadius: 10.0,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                item.emoji,
                style: const TextStyle(fontSize: 15.0),
              ),
              const SizedBox(width: 6.0),
              Flexible(
                child: Text(
                  item.label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 13.0,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected ? UColors.background : UColors.softWhite,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

typedef InterestTile = UInterestTile;
