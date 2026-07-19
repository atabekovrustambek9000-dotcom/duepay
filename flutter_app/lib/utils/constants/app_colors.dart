import 'package:flutter/material.dart';

class AppColors {
  // Background Colors
  static const Color background = Color(0xFFF5F6F6);
  static const Color whiteBg = Color(0xFFFFFFFF);
  static const Color bottomNavBackground = Color(0xFF072126);
  static const Color navbarIconCoverColor = Color(0xFF072126);
  // Primary Colors
  static const Color primary = Color(0xFF44F1A6);
  static Color primary40 = primary.withValues(alpha: 0.4);
  static Color selected = Color(0xFF2CA77B);

  // Text Colors
  static const Color textPrimary = Color(0xFF072126);
  static const Color textSecondary = Color(0xFF8D999B);
  static Color textPrimary30 = textPrimary.withValues(alpha: 0.3);
  static Color textPrimary40 = textPrimary.withValues(alpha: 0.4);
  static Color textPrimary60 = textPrimary.withValues(alpha: 0.6);
  static Color textPrimary80 = textPrimary.withValues(alpha: 0.8);

  //text field color
  static Color textfieldColor = textPrimary.withValues(alpha: 0.04);
  static const Color textfieldLevelColor = Color(0xFF596A6E);
  static const Color textfieldHintColor = Color(0xFFB2BABC);
  static const Color fieldBorderColor = Color(0xFF8D999B);
  static const Color arrowColor = Color(0xFF394D51);
  static const Color profileTextColor = Color(0xFF596A6E);
  static const Color chipBgColor = Color(0xFFECFEF6);

  static const Color borderColor = Color(0xFFE6E9E9);
  static const Color buttonColor = Color(0xFF44F1A6);
  static const Color disableColor = Color(0xFFE6E9E9);
  static const Color disableStarColor = Color(0xFFDDDDDD);
  static const Color lightRedColor = Color(0xFFFEEEEF);

  // Error/Warning/Success
  static const Color success = Color(0xFF88E788);
  static const Color error = Color(0xFFF5585B);
  static const Color warning = Color(0xFFFFAA00);
  static const Color cancel = Color(0xFFFB405A);

  //credit card
  static const Color creditCardColor = Color(0xFF38C688);
  static const Color cardTextColor = Color(0xFF25855B);


  // Utility
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF1A1717);
  static const Color orange = Color(0xFFF7931A);
  static const Color grey = Colors.grey;
  static const Color blue = Colors.blue;
  static const Color skyBlue = Color(0xFF41B1FC);
  static const Color green = Color(0xFF03A66D);
  static const Color ticketBtn = Color(0xFF88E788);
  static const Color reviewProgress = Color(0xFF30AB76);
  static const Color transparent = Colors.transparent;
  static const Color semiTransparent = Color(0xFF000000);
  static const Color pending = Color(0xFFF29339);
  static Color htmlField = primary.withValues(alpha: 0.1);
}
