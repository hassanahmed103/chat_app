import 'package:flutter/material.dart';


class CustomTextTheme {
  static TextTheme textTheme(BuildContext context) {
    final theme = Theme.of(context);
    return TextTheme(
      // Display - Large headings
      displayLarge: theme.textTheme.displayLarge?.copyWith(
        fontSize: 32,
        fontWeight: FontWeight.bold,
      ),
      displayMedium: theme.textTheme.displayMedium?.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
      displaySmall: theme.textTheme.displaySmall?.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w600,
      ),

      // Headline - Page titles
      headlineLarge: theme.textTheme.headlineLarge?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      headlineMedium: theme.textTheme.headlineMedium?.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      headlineSmall: theme.textTheme.headlineSmall?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),

      // Title - Section headers
      titleMedium: theme.textTheme.titleMedium?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
      titleSmall: theme.textTheme.titleSmall?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),

      // Body - Regular text
      bodyLarge: theme.textTheme.bodyLarge?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
      bodyMedium: theme.textTheme.bodyMedium?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.normal,
      ),
      bodySmall: theme.textTheme.bodySmall?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),

      // Label - Buttons and small text
      labelLarge: theme.textTheme.labelLarge?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
      ),
      labelMedium: theme.textTheme.labelMedium?.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
      labelSmall: theme.textTheme.labelSmall?.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
