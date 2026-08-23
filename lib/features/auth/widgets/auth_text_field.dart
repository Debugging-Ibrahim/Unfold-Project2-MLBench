import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/constants/colors.dart';

/// UAuthTextField: Reusable input field for authentication screens.
/// Features a Bright Sun (#FCDB32) yellow center-aligned top label,
/// left-aligned input text & hint, Blue Slate (#222D49) fill with 100% smooth rounded pill shape,
/// NO OUTLINE, and optional password visibility toggle.
class UAuthTextField extends StatelessWidget {
  const UAuthTextField({
    super.key,
    required this.label,
    required this.hintText,
    required this.controller,
    this.isPassword = false,
    this.isObscured = false,
    this.onToggleVisibility,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.onChanged,
  });

  final String label;
  final String hintText;
  final TextEditingController controller;
  final bool isPassword;
  final bool isObscured;
  final VoidCallback? onToggleVisibility;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        // 1. Top Label -> Bright Sun Yellow & Center Aligned
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: UColors.brightSun, // Bright Sun Yellow per reference mockup
            ),
          ),
        ),

        // 2. Smooth Rounded Pill Input (Blue Slate #222D49 fill, OutlineInputBorder.none)
        SizedBox(
          height: 56.0,
          child: TextField(
            controller: controller,
            obscureText: isPassword && isObscured,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            onChanged: onChanged,
            textAlign: TextAlign.left, // Left aligned input text and hint
            style: const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 15.0,
              fontWeight: FontWeight.w500,
              color: UColors.softWhite,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: UColors.surface, // Blue Slate #222D49
              hintText: hintText,
              hintStyle: TextStyle(
                fontFamily: 'Manrope',
                fontSize: 15.0,
                fontWeight: FontWeight.w400,
                color: UColors.coolGray.withValues(alpha: 0.5),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 16.0,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(28.0),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(28.0),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(28.0),
                borderSide: BorderSide.none,
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(28.0),
                borderSide: BorderSide.none,
              ),
              suffixIcon: isPassword
                  ? IconButton(
                      onPressed: onToggleVisibility,
                      icon: Icon(
                        isObscured ? Iconsax.eye_slash : Iconsax.eye,
                        color: UColors.slateGray,
                        size: 20.0,
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}

typedef AuthTextField = UAuthTextField;
