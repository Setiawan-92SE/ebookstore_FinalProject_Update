import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';

ThemeData buildAppTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.inkDeep,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.goldBright,
      secondary: AppColors.goldMuted,
      surface: AppColors.inkSurface,
      onPrimary: AppColors.inkDeep,
      onSurface: AppColors.textPrimary,
      error: AppColors.error,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.inkDeep,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: AppTypography.display,
        fontSize: 20,
        fontStyle: FontStyle.italic,
        color: AppColors.textPrimary,
      ),
      iconTheme: const IconThemeData(color: AppColors.goldMuted),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.inkSurface,
      selectedItemColor: AppColors.goldBright,
      unselectedItemColor: AppColors.textDisabled,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: const TextStyle(
        fontFamily: AppTypography.label,
        fontSize: 10,
        letterSpacing: 1.2,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.inkSurface,
      indicatorColor: AppColors.goldBright.withOpacity(0.2),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: AppColors.goldBright);
        }
        return const IconThemeData(color: AppColors.textDisabled);
      }),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const TextStyle(
            fontFamily: AppTypography.label,
            fontSize: 11,
            letterSpacing: 1.2,
            color: AppColors.goldBright,
          );
        }
        return const TextStyle(
          fontFamily: AppTypography.label,
          fontSize: 11,
          letterSpacing: 1.2,
          color: AppColors.textDisabled,
        );
      }),
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.goldGhost,
      thickness: 0.5,
    ),
    iconTheme: const IconThemeData(color: AppColors.goldMuted, size: 22),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppColors.goldMuted),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.goldMuted,
        side: const BorderSide(color: AppColors.goldMuted, width: 0.8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.goldBright,
        foregroundColor: AppColors.inkDeep,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(2),
        ),
        padding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 24,
        ),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.goldBright,
      foregroundColor: AppColors.inkDeep,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.inkLift,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 12,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: AppColors.goldGhost, width: 0.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: AppColors.goldGhost, width: 0.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: AppColors.goldBright, width: 1.0),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: AppColors.error),
      ),
      labelStyle: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 13,
      ),
      hintStyle: const TextStyle(
        color: AppColors.textDisabled,
        fontSize: 14,
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.inkSurface,
      contentTextStyle: const TextStyle(color: AppColors.textPrimary),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.inkSurface,
      titleTextStyle: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 18,
        fontFamily: AppTypography.display,
      ),
      contentTextStyle: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 14,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.inkLift,
      selectedColor: AppColors.goldBright,
      disabledColor: AppColors.inkSurface,
      labelStyle: const TextStyle(color: AppColors.textPrimary, fontSize: 12),
      secondaryLabelStyle: const TextStyle(
        color: AppColors.inkDeep,
        fontSize: 12,
      ),
      brightness: Brightness.dark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2),
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.inkSurface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2),
      ),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: AppColors.inkSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2),
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.inkSurface,
      shape: RoundedRectangleBorder(),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.goldBright,
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.goldBright;
        }
        return AppColors.textDisabled;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.goldBright.withOpacity(0.3);
        }
        return AppColors.goldGhost;
      }),
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: AppColors.inkDeep,
      unselectedLabelColor: AppColors.textSecondary,
      indicatorSize: TabBarIndicatorSize.tab,
      labelStyle: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 12,
        fontFamily: AppTypography.label,
      ),
      unselectedLabelStyle: const TextStyle(
        fontSize: 12,
        fontFamily: AppTypography.label,
      ),
    ),
  );
}
