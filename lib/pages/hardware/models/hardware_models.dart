import 'package:flutter/material.dart';
import 'package:rapidefi/utils/hardware/analysis/hardware_analysis_models.dart';

export 'package:rapidefi/utils/hardware/analysis/hardware_analysis_models.dart';

class HardwareThemeColors {
  const HardwareThemeColors({
    required this.cardColor,
    required this.borderColor,
    required this.textColor,
    required this.noteColor,
    required this.buttonColor,
    required this.highlightColor,
    required this.progressTrack,
  });

  final Color cardColor;
  final Color borderColor;
  final Color textColor;
  final Color noteColor;
  final Color buttonColor;
  final Color highlightColor;
  final Color progressTrack;
}

HardwareThemeColors hardwareThemeColors(BuildContext context) {
  final theme = Theme.of(context);
  final dark = theme.brightness == Brightness.dark;
  return HardwareThemeColors(
    cardColor: dark ? const Color(0xFF171717) : const Color(0xFFF4F4F4),
    borderColor: dark ? const Color(0xFF777777) : const Color(0xFFB8B8B8),
    textColor: theme.colorScheme.onSurface,
    noteColor: dark ? const Color(0xFFD0D0D0) : const Color(0xFF666666),
    buttonColor: theme.colorScheme.surface,
    highlightColor: theme.colorScheme.primary,
    progressTrack: dark ? const Color(0xFF383838) : const Color(0xFFE0E0E0),
  );
}

extension CompatibilityNoteColor on CompatibilityNote {
  Color get color {
    return switch (level) {
      CompatibilityLevel.supported => const Color(0xFF4CAF50),
      CompatibilityLevel.limited => const Color(0xFFFFB627),
      CompatibilityLevel.unsupported => const Color(0xFFD94B4B),
    };
  }
}
