import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

abstract final class ToastUtil {
  static Future<bool?> _show(String message, Color color) {
    return Fluttertoast.showToast(
      msg: message,
      backgroundColor: color,
      textColor: Colors.white,
    );
  }

  static Future<bool?> success(String message) {
    return _show(message, Colors.green.shade800);
  }

  static Future<bool?> error(String message) {
    return _show(message, Colors.red.shade800);
  }
}
