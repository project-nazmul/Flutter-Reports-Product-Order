import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// --- App Colors ---
Color mainColor = const Color(0xFF00796B); // Professional Teal
Color backgroundColor = const Color(0xFFF8FAFB); // Modern Off-white

// --- Custom Snackbar (Toast alternative) ---
void showInToast({required String title, required String message, required bool right}) {
  Get.snackbar(
    title,
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: right ? const Color(0xFFE8F5E9) : const Color(0xFFFFEBEE),
    colorText: right ? const Color(0xFF2E7D32) : const Color(0xFFC62828),
    icon: Icon(right ? Icons.check_circle_outline : Icons.error_outline, color: right ? const Color(0xFF2E7D32) : const Color(0xFFC62828)),
    duration: const Duration(seconds: 3),
    margin: EdgeInsets.all(16.r),
    borderRadius: 12.r,
    snackStyle: SnackStyle.FLOATING,
    boxShadows: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 10, offset: const Offset(0, 4))],
  );
}
