import 'package:chat_app/core/presentation/theme/custom_textTheme.dart';
import 'package:chat_app/core/presentation/theme/palette_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

base mixin CustomTheme {
  ThemeData _properties(BuildContext context, Brightness brightness) {
    final textTheme = CustomTextTheme.textTheme(context).apply(
      fontFamily: 'SF Pro Display', // iOS style font
      bodyColor: brightness == Brightness.dark
          ? Palette.onDarkSurface
          : Palette.onLightSurface,
      displayColor: brightness == Brightness.dark
          ? Palette.onDarkSurface
          : Palette.onLightSurface,
    );

    final isDark = brightness == Brightness.dark;

    return ThemeData(
      primaryColor: Palette.primary,
      brightness: brightness,
      textTheme: textTheme,
      scaffoldBackgroundColor: isDark ? Palette.darkSurface : Palette.lightSurface,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: Palette.primary,
        onPrimary: Palette.onPrimary,
        secondary: Palette.secondary,
        onSecondary: Palette.onSecondary,
        error: Palette.error,
        onError: Colors.white,
        surface: isDark ? Palette.cardDark : Palette.cardLight,
        onSurface: isDark ? Palette.onDarkSurface : Palette.onLightSurface,
        surfaceContainerHighest: isDark ? Palette.neutral800 : Palette.neutral100,
      ),

      // Divider
      dividerColor: isDark ? Palette.neutral800 : Palette.neutral200,
      dividerTheme: DividerThemeData(
        color: isDark ? Palette.neutral800 : Palette.neutral200,
        space: 1,
        thickness: 1,
      ),

      // Primary button (black background)
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: isDark ? Palette.onDarkSurface : Palette.primary,
          foregroundColor: isDark ? Palette.onLightSurface : Palette.onPrimary,
          minimumSize: const Size.fromHeight(56),
          textStyle: textTheme.labelLarge,
          disabledBackgroundColor: Palette.neutral300,
          disabledForegroundColor: Palette.neutral500,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
      ),

      // Elevated button
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: isDark ? Palette.onDarkSurface : Palette.primary,
          foregroundColor: isDark ? Palette.onLightSurface : Palette.onPrimary,
          minimumSize: const Size.fromHeight(56),
          textStyle: textTheme.labelLarge,
          disabledBackgroundColor: Palette.neutral300,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
      ),

      // Outlined button (for social buttons)
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          minimumSize: const Size.fromHeight(56),
          textStyle: textTheme.labelLarge,
          side: BorderSide(
            color: isDark ? Palette.neutral700 : Palette.neutral200,
            width: 1.5,
          ),
          foregroundColor: isDark ? Palette.onDarkSurface : Palette.onLightSurface,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
      ),

      // Text fields
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark
            ? Palette.neutral900.withOpacity(0.5)
            : Palette.neutral50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: isDark ? Palette.neutral700 : Palette.neutral300,
            width: 1.5,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: isDark ? Palette.neutral700 : Palette.neutral300,
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: isDark ? Palette.onDarkSurface : Palette.primary,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Palette.error,
            width: 1.5,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Palette.error,
            width: 2,
          ),
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(
          color: Palette.neutral400,
        ),
        prefixIconConstraints: const BoxConstraints(
          minWidth: 48,
          minHeight: 24,
        ),
        suffixIconConstraints: const BoxConstraints(
          minWidth: 48,
          minHeight: 24,
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 20,
        ),
      ),

      // Text button
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          foregroundColor: isDark ? Palette.onDarkSurface : Palette.onLightSurface,
          textStyle: textTheme.labelMedium,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        ),
      ),

      // AppBar
      appBarTheme: AppBarTheme(
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        scrolledUnderElevation: 0,
        backgroundColor: isDark ? Palette.darkSurface : Palette.lightSurface,
        foregroundColor: isDark ? Palette.onDarkSurface : Palette.onLightSurface,
        iconTheme: IconThemeData(
          color: isDark ? Palette.onDarkSurface : Palette.onLightSurface,
          size: 24,
        ),
        titleTextStyle: textTheme.headlineMedium?.copyWith(
          color: isDark ? Palette.onDarkSurface : Palette.onLightSurface,
        ),
        toolbarHeight: 64,
        systemOverlayStyle: isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
      ),

      // Icons
      iconTheme: IconThemeData(
        color: isDark ? Palette.onDarkSurface : Palette.onLightSurface,
        size: 24,
      ),

      // Icon buttons
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: isDark ? Palette.onDarkSurface : Palette.onLightSurface,
          iconSize: 24,
        ),
      ),

    );
  }

  ThemeData lightTheme(BuildContext context) =>
      _properties(context, Brightness.light);

  ThemeData darkTheme(BuildContext context) =>
      _properties(context, Brightness.dark);
}

/*
      // Bottom navigation
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        elevation: 0,
        backgroundColor: isDark ? Palette.cardDark : Palette.cardLight,
        selectedItemColor: isDark ? Palette.onDarkSurface : Palette.primary,
        unselectedItemColor: Palette.neutral500,
        selectedLabelStyle: textTheme.labelSmall,
        unselectedLabelStyle: textTheme.labelSmall,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
      ),

      // Switch
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return isDark ? Palette.onDarkSurface : Palette.primary;
          }
          return Palette.neutral400;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return isDark
                ? Palette.onDarkSurface.withOpacity(0.5)
                : Palette.primary.withOpacity(0.5);
          }
          return Palette.neutral300;
        }),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),

      // Dialogs
      dialogTheme: DialogThemeData(
        backgroundColor: isDark ? Palette.cardDark : Palette.cardLight,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),

      // Bottom sheets
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: isDark ? Palette.cardDark : Palette.cardLight,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
      ),

      // List tiles
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        iconColor: isDark ? Palette.onDarkSurface : Palette.onLightSurface,
        textColor: isDark ? Palette.onDarkSurface : Palette.onLightSurface,
      ),

      // Chips
      chipTheme: ChipThemeData(
        backgroundColor: isDark ? Palette.neutral800 : Palette.neutral100,
        labelStyle: textTheme.labelMedium,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),*/