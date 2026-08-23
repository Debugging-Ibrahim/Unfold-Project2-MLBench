import 'dart:io';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../utils/constants/colors.dart';

/// UUserAvatar: Universal avatar widget supporting:
/// - Asset image paths (assets/...)
/// - Local File paths (gallery picks)
/// - Network URLs (https://...)
/// - Name Initials fallback (if imagePath is empty or initials param provided)
class UUserAvatar extends StatelessWidget {
  const UUserAvatar({
    super.key,
    required this.imagePath,
    this.initials,
    this.size = 80.0,
    this.borderWidth = 2.0,
    this.borderColor = UColors.brightSun,
    this.showBorder = true,
  });

  final String imagePath;
  final String? initials; // e.g. "JD" for John Doe
  final double size;
  final double borderWidth;
  final Color borderColor;
  final bool showBorder;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(showBorder ? borderWidth + 0.5 : 0.0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: showBorder
            ? Border.all(
                color: borderColor,
                width: borderWidth,
              )
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size / 2),
        child: _buildAvatarContent(),
      ),
    );
  }

  Widget _buildAvatarContent() {
    if (imagePath.isEmpty) {
      return _buildInitialsOrIcon();
    }

    if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
      return Image.network(
        imagePath,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        errorBuilder: (context, error, stackTrace) => _buildInitialsOrIcon(),
      );
    } else if (imagePath.startsWith('assets/')) {
      return Image.asset(
        imagePath,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        errorBuilder: (context, error, stackTrace) => _buildInitialsOrIcon(),
      );
    } else {
      final file = File(imagePath);
      if (file.existsSync()) {
        return Image.file(
          file,
          fit: BoxFit.cover,
          gaplessPlayback: true,
          errorBuilder: (context, error, stackTrace) => _buildInitialsOrIcon(),
        );
      }
      return _buildInitialsOrIcon();
    }
  }

  Widget _buildInitialsOrIcon() {
    final text = initials?.trim() ?? '';
    if (text.isNotEmpty) {
      return Container(
        color: UColors.surface,
        child: Center(
          child: Text(
            text.toUpperCase(),
            style: TextStyle(
              fontFamily: 'Manrope',
              fontSize: size * 0.32,
              fontWeight: FontWeight.w800,
              color: UColors.brightSun,
              letterSpacing: 1.0,
            ),
          ),
        ),
      );
    }

    return Container(
      color: UColors.surface,
      child: Icon(
        Iconsax.user,
        color: UColors.coolGray,
        size: size * 0.45,
      ),
    );
  }
}
