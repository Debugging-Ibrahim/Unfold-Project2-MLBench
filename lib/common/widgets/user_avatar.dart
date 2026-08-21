import 'dart:io';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../utils/constants/colors.dart';

/// UUserAvatar: Universal avatar widget supporting asset paths, local File paths (gallery), and network URLs.
class UUserAvatar extends StatelessWidget {
  const UUserAvatar({
    super.key,
    required this.imagePath,
    this.size = 80.0,
    this.borderWidth = 2.0,
    this.borderColor = UColors.brightSun,
    this.showBorder = true,
  });

  final String imagePath;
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
        child: _buildAvatarImage(imagePath),
      ),
    );
  }

  Widget _buildAvatarImage(String path) {
    if (path.isEmpty) {
      return _buildFallbackIcon();
    }

    if (path.startsWith('http://') || path.startsWith('https://')) {
      return Image.network(
        path,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        errorBuilder: (context, error, stackTrace) => _buildFallbackIcon(),
      );
    } else if (path.startsWith('assets/')) {
      return Image.asset(
        path,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        errorBuilder: (context, error, stackTrace) => _buildFallbackIcon(),
      );
    } else {
      final file = File(path);
      if (file.existsSync()) {
        return Image.file(
          file,
          fit: BoxFit.cover,
          gaplessPlayback: true,
          errorBuilder: (context, error, stackTrace) => _buildFallbackIcon(),
        );
      }
      return _buildFallbackIcon();
    }
  }

  Widget _buildFallbackIcon() {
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
