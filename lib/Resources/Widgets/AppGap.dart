
import 'package:flutter/material.dart';

class AppGap extends StatelessWidget {
  final double? height;
  final double? width;

  const AppGap({super.key, this.height, this.width});

  const AppGap.v(double h, {super.key}) : height = h, width = null;
  const AppGap.h(double w, {super.key}) : height = null, width = w;

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height, width: width);
  }
}
