import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      scaffoldBackgroundColor: const Color(0xFF1E1E2C),
      textTheme: GoogleFonts.poppinsTextTheme(),
    );
  }
}
