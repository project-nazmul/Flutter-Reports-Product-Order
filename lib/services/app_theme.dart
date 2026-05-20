import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:reports/services/services.dart';

class AppTheme {
  // Brand Colors
  static const Color primaryTeal = Color(0xFF008080);
  static const Color darkTeal = Color(0xFF002020);

  // Surface Colors
  static const Color lightSurface = Color(0xFFF8FAFA);
  static const Color darkSurface = Color(0xFF0D1414); // Very deep teal-tinted charcoal
  static const Color darkInputFill = Color(0xFF1A2626); // Slightly lighter for input fields

  static ThemeData get lightTheme => _buildTheme(Brightness.light);
  static ThemeData get darkTheme => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryTeal,
        brightness: brightness,
        primary: primaryTeal,
        secondary: const Color(0xFF006666),
        surface: isDark ? darkSurface : lightSurface,
      ),

      // Typography
      textTheme: TextTheme(
        displayLarge: TextStyle(
          fontSize: 32.sp,
          fontWeight: FontWeight.bold,
          color: isDark ? Colors.white : darkTeal,
        ),
        bodyMedium: TextStyle(
          fontSize: 16.sp,
          color: isDark ? Colors.white70 : const Color(0xFF2F3F3F),
        ),
      ),

      // Inputs (Login, OTP, Register)
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        labelStyle: TextStyle(color: mainColor.withValues(alpha: 0.6), fontSize: 14.sp, fontWeight: FontWeight.w500),
        floatingLabelStyle: TextStyle(color: mainColor, fontWeight: FontWeight.bold, fontSize: 16.sp),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(
            color: Colors.grey.shade300,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(
            color: Colors.grey.shade300,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: primaryTeal, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: Color(0xFFB00020), width: 1),
        ),
        // Border when user clicks a field that has an error
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
        ),
        hintStyle: TextStyle(
          color: isDark ? Colors.white30 : Colors.grey,
          fontSize: 14.sp,
        ),
      ),

      // Buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryTeal,
          foregroundColor: Colors.white,
          minimumSize: Size(double.infinity, 54.h),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
          textStyle: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
          elevation: 0,
        ),
      ),

      // Selection
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: primaryTeal,
        selectionColor: primaryTeal.withValues(alpha: 0.3),
        selectionHandleColor: primaryTeal,
      ),

      // AppBar
      appBarTheme: AppBarTheme(
        centerTitle: Platform.isIOS,
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: isDark ? Colors.white : darkTeal),
        // This ensures status bar icons (clock/battery) match the theme
        systemOverlayStyle: isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
        titleTextStyle: TextStyle(
          color: isDark ? Colors.white : darkTeal,
          fontSize: 18.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}