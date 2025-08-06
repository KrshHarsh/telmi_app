import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ShortMessageUtils {
  static Future<void> showSuccess(String message) async {
    await Future.delayed(const Duration(milliseconds: 50));
    Fluttertoast.showToast(
      msg: "✅ Success: $message",
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.green.shade800,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  static Future<void> showError(String message) async {
    await Future.delayed(const Duration(milliseconds: 50));
    Fluttertoast.showToast(
      msg: "❌ Error: $message",
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.red.shade800,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }
}
