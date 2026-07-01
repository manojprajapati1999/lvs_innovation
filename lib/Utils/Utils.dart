
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

enum OperationType { create, read, update, delete }

class Utils {
  // static const String baseUrl = "https://live.lvsinnovation.com/api/"; // Live
  static const String baseUrl = "https://demo.lvsinnovation.com/api/"; // UAT

  static String statusCodeErrorHandler(int statusCode) {
    switch (statusCode)
    {
      case 400:
        return "Bad Request!";
      case 401:
        return "Unauthorized!";
      case 403:
        return "Forbidden!";
      case 404:
        return "Not Found!";
      case 500:
        return "Internal Server Error!";
      default:
        return "Something Went Wrong!";
    }
  }

  TimeOfDay convertToTimeOfDay(String timeString) {
    List<String> parts = timeString.split(':');
    int hour = int.parse(parts[0]);
    int minute = int.parse(parts[1]);
    return TimeOfDay(hour: hour, minute: minute);
  }

  static void toastMessage(String message) {
    Fluttertoast.showToast(
      msg: message,
      backgroundColor: const Color(0xFF000000),
      textColor: const Color(0xFFFFFFFF),
    );
  }
}
