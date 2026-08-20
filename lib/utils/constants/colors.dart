import 'package:flutter/material.dart';

class UColors {
  UColors._();

  // Core Brand Colors — matches Unfold design system
  static const Color primary = Color(0xFFFCDB32);       // Bright Sun — Brand / primary action
  static const Color primaryLight = Color(0xFFFFE66D);  // Sunlight — Highlight / light primary
  static const Color primaryDark = Color(0xFFD5B516);   // Deep Sun — Pressed / darker primary

  // Background Colors
  static const Color background = Color(0xFF141D38);    // Big Stone — Main application background
  static const Color backgroundDeep = Color(0xFF0B1024);// Midnight — Deep background / bottom nav

  // Surface Colors
  static const Color surface = Color(0xFF222D49);       // Blue Slate — Cards / containers / input fill
  static const Color surfaceElevated = Color(0xFF3A4662);// Steel Blue — Elevated / selected surfaces
  static const Color border = Color(0xFF303A59);        // Dark Border — Borders / dividers

  // Accent Colors
  static const Color accentBlue = Color(0xFF7186B3);    // Dusty Blue — Search / links / info
  static const Color accentPurple = Color(0xFF8A7BA8);  // Muted Lavender — Discovery / interests
  static const Color accentCoral = Color(0xFFC87578);   // Warm Coral — Likes / social emphasis
  static const Color accentGreen = Color(0xFF789B86);   // Sage — Success / positive states

  // Text Colors
  static const Color textPrimary = Color(0xFFF3F1E8);   // Soft White — Main text
  static const Color textSecondary = Color(0xFFAEB7C9); // Cool Gray — Supporting text
  static const Color textMuted = Color(0xFF707B94);     // Slate Gray — Placeholder / disabled text

  // Semantic Colors
  static const Color success = Color(0xFF789B86);       // Sage — Successful actions
  static const Color warning = Color(0xFFD39A45);       // Warm Amber — Attention / warning
  static const Color error = Color(0xFFC75C64);         // Crimson — Errors / validation
  static const Color info = Color(0xFF7186B3);          // Dusty Blue — Informational messages

  // Neutral Shades & Legacy compatibility aliases
  static const Color black = Color(0xFF0B1024);
  static const Color white = Color(0xFFF3F1E8);
  static const Color darkGrey = Color(0xFF707B94);
  static const Color grey = Color(0xFFAEB7C9);
  static const Color lightGrey = Color(0xFF222D49);
  static const Color buttonPrimary = Color(0xFFFCDB32);
  static const Color buttonSecondary = Color(0xFF222D49);
  static const Color buttonDisabled = Color(0xFF707B94);

  // Named Token Aliases
  static const Color brightSun = primary;
  static const Color sunlight = primaryLight;
  static const Color deepSun = primaryDark;
  static const Color bigStone = background;
  static const Color midnight = backgroundDeep;
  static const Color blueSlate = surface;
  static const Color steelBlue = surfaceElevated;
  static const Color dustyBlue = accentBlue;
  static const Color mutedLavender = accentPurple;
  static const Color warmCoral = accentCoral;
  static const Color sage = accentGreen;
  static const Color softWhite = textPrimary;
  static const Color coolGray = textSecondary;
  static const Color slateGray = textMuted;

  // Third-Party Brand Colors
  static const Color googleRed = Color(0xFFEA4335);
  static const Color googleYellow = Color(0xFFFBBC05);
  static const Color googleGreen = Color(0xFF34A853);
  static const Color googleBlue = Color(0xFF4285F4);
}
