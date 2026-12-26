import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

const forest = Color(0xFF00452A);
const forest2 = Color(0xFF1B5E3F);
const terracotta = Color(0xFF974818);
const canvas = Color(0xFFF4FBF6);
const ink = Color(0xFF161D1A);
const muted = Color(0xFF404942);
const line = Color(0xFFBFC9C0);
const surfaceLow = Color(0xFFEFF5F0);
const successContainer = Color(0xFF95F7B9);
const warningContainer = Color(0xFFFFDCBF);
const errorContainer = Color(0xFFFFDAD7);

ThemeData get kindredTheme {
  final base = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: canvas,
    colorScheme: const ColorScheme.light(
      primary: forest,
      onPrimary: Colors.white,
      primaryContainer: forest2,
      onPrimaryContainer: Color(0xFF93D5AE),
      secondary: terracotta,
      onSecondary: Colors.white,
      surface: canvas,
      onSurface: ink,
      onSurfaceVariant: muted,
      outlineVariant: line,
      error: Color(0xFFB22A2C),
      onError: Colors.white,
      errorContainer: errorContainer,
      onErrorContainer: Color(0xFF900D18),
    ),
  );

  return base.copyWith(
    textTheme: TextTheme(
      headlineLarge: GoogleFonts.plusJakartaSans(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 30 / 24,
        letterSpacing: -0.25,
        color: ink,
      ),
      headlineMedium: GoogleFonts.plusJakartaSans(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 26 / 20,
        letterSpacing: -0.2,
        color: ink,
      ),
      titleLarge: GoogleFonts.plusJakartaSans(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 22 / 16,
        color: ink,
      ),
      titleMedium: GoogleFonts.instrumentSans(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        height: 20 / 15,
        color: ink,
      ),
      bodyLarge: GoogleFonts.instrumentSans(
        fontSize: 16,
        height: 24 / 16,
        color: muted,
      ),
      bodyMedium: GoogleFonts.instrumentSans(
        fontSize: 14,
        height: 20 / 14,
        color: muted,
      ),
      bodySmall: GoogleFonts.instrumentSans(
        fontSize: 12,
        height: 18 / 12,
        color: muted,
      ),
      labelLarge: GoogleFonts.instrumentSans(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 18 / 14,
      ),
      labelMedium: GoogleFonts.instrumentSans(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        height: 16 / 12,
      ),
      labelSmall: GoogleFonts.instrumentSans(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        height: 14 / 12,
      ),
    ),
  );
}

String formatUsd(num amount, {bool decimals = false}) {
  final fixed = amount.toStringAsFixed(decimals ? 2 : 0);
  final parts = fixed.split('.');
  final grouped = parts.first.replaceAllMapped(
    RegExp(r'(\d)(?=(\d{3})+$)'),
    (match) => '${match[1]},',
  );
  return '\$$grouped${parts.length > 1 ? '.${parts[1]}' : ''}';
}

double parseUsd(String amount) =>
    double.tryParse(amount.replaceAll(',', '').replaceAll('\$', '')) ?? 0;
