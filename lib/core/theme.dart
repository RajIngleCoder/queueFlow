import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors based on CSS tokens
  static const primary = Color(0xff0058bc);
  static const primaryContainer = Color(0xff0070eb);
  static const onPrimary = Color(0xffffffff);
  
  static const secondary = Color(0xff006e28);
  static const secondaryContainer = Color(0xff6ffb85);
  static const onSecondary = Color(0xffffffff);
  static const onSecondaryContainer = Color(0xff00732a);
  
  static const tertiary = Color(0xff745b00);
  static const tertiaryContainer = Color(0xffd0a600);
  static const tertiaryFixedDim = Color(0xfff1c100);
  static const onTertiary = Color(0xffffffff);
  
  static const error = Color(0xffba1a1a);
  static const errorContainer = Color(0xffffdad6);
  
  static const surface = Color(0xfffcf8fb);
  static const surfaceDim = Color(0xffdcd9dc);
  static const surfaceBright = Color(0xfffcf8fb);
  static const surfaceVariant = Color(0xffe4e2e4);
  
  static const surfaceContainerLowest = Color(0xffffffff);
  static const surfaceContainerLow = Color(0xfff6f3f5);
  static const surfaceContainer = Color(0xfff0edef);
  static const surfaceContainerHigh = Color(0xffeae7ea);
  static const surfaceContainerHighest = Color(0xffe4e2e4);
  
  static const onSurface = Color(0xff1b1b1d);
  static const onSurfaceVariant = Color(0xff414755);
  
  static const outline = Color(0xff717786);
  static const outlineVariant = Color(0xffc1c6d7);
  
  static const inverseSurface = Color(0xff303032);
  static const inverseOnSurface = Color(0xfff3f0f2);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: primary,
        onPrimary: onPrimary,
        primaryContainer: primaryContainer,
        onPrimaryContainer: onPrimary,
        secondary: secondary,
        onSecondary: onSecondary,
        secondaryContainer: secondaryContainer,
        onSecondaryContainer: onSecondaryContainer,
        tertiary: tertiary,
        onTertiary: onTertiary,
        tertiaryContainer: tertiaryContainer,
        onTertiaryContainer: onTertiary,
        error: error,
        onError: onPrimary,
        errorContainer: errorContainer,
        onErrorContainer: error,
        background: surface,
        onBackground: onSurface,
        surface: surface,
        onSurface: onSurface,
        surfaceVariant: surfaceVariant,
        onSurfaceVariant: onSurfaceVariant,
        outline: outline,
        outlineVariant: outlineVariant,
        inverseSurface: inverseSurface,
        onInverseSurface: inverseOnSurface,
      ),
      textTheme: GoogleFonts.interTextTheme(),
      scaffoldBackgroundColor: surfaceContainerLow,
      appBarTheme: const AppBarTheme(
        backgroundColor: surface,
        foregroundColor: onSurface,
        elevation: 0,
        centerTitle: true,
      ),
    );
  }
}
