
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:lvs_innovation/Resources/Widgets/AppGap.dart';

class AppTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode? currentFocusNode;
  final String? externalLabel;
  final String? hint;
  final bool obscureText;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final EdgeInsets? contentPadding;

  const AppTextFormField({
    super.key,
    required this.controller,
    this.currentFocusNode,
    this.externalLabel,
    this.hint,
    this.obscureText = false,
    this.suffixIcon,
    this.validator,
    this.keyboardType,
    this.contentPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (externalLabel != null) ...[
          Text(
            externalLabel!,
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF7E8494),
            ),
          ),
          AppGap.v(1.h),
        ],

        TextFormField(
          controller: controller,
          focusNode: currentFocusNode,
          obscureText: obscureText,
          keyboardType: keyboardType,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF1E232C),
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: const Color(0xFF9EA3AE),
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
            filled: true,
            fillColor: const Color(0xFFF5F6F8),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: contentPadding ?? EdgeInsets.symmetric(
              horizontal: 4.w,
              vertical: 1.h,
            ),
            suffixIcon: suffixIcon,
          ),
          validator: validator,
        ),
      ],
    );
  }
}
