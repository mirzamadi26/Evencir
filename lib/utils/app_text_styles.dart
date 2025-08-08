import 'package:evencir_task/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  static List<int> fontSizes = List.generate(25, (index) => index + 8);

  static Map<int, TextStyle Function(FontWeight, Color)> playFairDisplay = {
    for (var size in fontSizes)
      size:
          (weight, color) => GoogleFonts.playfairDisplay(
            fontSize: size.toDouble(),
            fontWeight: weight,
            color: color,
          ),
  };

  static Map<int, TextStyle Function(FontWeight, Color)> poppins = {
    for (var size in fontSizes)
      size:
          (weight, color) => GoogleFonts.poppins(
            fontSize: size.toDouble(),
            fontWeight: weight,
            color: color,
          ),
  };

  static TextStyle getPlayfair(
    double size,
    FontWeight weight, [
    Color color = AppColors.primaryColor,
  ]) {
    if (playFairDisplay.containsKey(size)) {
      return playFairDisplay[size]!(weight, color);
    } else {
      return GoogleFonts.playfairDisplay(
        fontSize: size,
        fontWeight: weight,
        color: color,
      );
    }
  }

  static TextStyle getPoppins(
    double size,
    FontWeight weight, [
    Color color = AppColors.primaryColor,
  ]) {
    if (poppins.containsKey(size)) {
      return poppins[size]!(weight, color);
    } else {
      return GoogleFonts.poppins(
        fontSize: size,
        fontWeight: weight,
        color: color,
      );
    }
  }
}
