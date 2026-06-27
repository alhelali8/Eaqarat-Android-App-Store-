import 'dart:core';
import 'package:flutter/material.dart';

class MyTextFieldUnder extends StatelessWidget {
  final String? hint;
  final String? labelText;
  final int? maxLength;
  final Widget? prefixIcon;
  final TextEditingController? controller;
  final bool obscureText;
  final TextInputAction? textInputAction;
  final TextInputType? textInputType;
  final VoidCallback? onClick;
  final Color? colorfill;
  final Color? colorborder;
  final int? maxLines;
  final Widget? suffixIcon;
  final VoidCallback? onTapSuffixIcon;
  final bool? filled;
  final double? borderRadius;

  final ValueChanged<String>? onChange;
  final String? errorText;
  final bool? isEnable;

  MyTextFieldUnder(
      {this.onTapSuffixIcon,
      this.suffixIcon,
      this.borderRadius,
      this.maxLines,
      this.filled,
      this.colorfill,
      this.colorborder,
      this.isEnable,
      this.onClick,
      this.textInputType,
      this.textInputAction,
      this.hint,
      this.controller,
      this.labelText,
      this.prefixIcon,
      this.maxLength,
      this.onChange,
      this.errorText,
      this.obscureText = false});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChange,
      controller: controller,
      enabled: isEnable,
      obscureText: obscureText,
      cursorColor: Colors.black,
      textInputAction: textInputAction,
      keyboardType: textInputType,
      maxLines: maxLines,
      maxLength: maxLength,
      decoration: InputDecoration(
          errorText: errorText,
          suffixIcon: suffixIcon == null
              ? null
              : IconButton(
                  icon: suffixIcon!,
                  onPressed: onTapSuffixIcon,
                ),
          hintText: hint,
          labelText: labelText,
          prefixIcon: prefixIcon == null ? null : prefixIcon,
          filled: filled == null ? false : true,
          fillColor: colorfill == null ? colorfill : colorfill,

          //========في حالة الظهور العادي=======================
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(
                color: colorborder == null ? Colors.grey : colorborder!,
                width: 1),
            borderRadius: borderRadius == null
                ? BorderRadius.circular(0)
                : BorderRadius.circular(borderRadius!),
          ),

          //============في حالة الطغط تظهر هذا التاثيرات
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.blueAccent, width: 3),
            borderRadius: borderRadius == null
                ? BorderRadius.circular(0)
                : BorderRadius.circular(borderRadius!),
          ),

          //========في حالة اظهار خطاء=======================
          errorBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.red, width: 1),
            borderRadius: borderRadius == null
                ? BorderRadius.circular(0)
                : BorderRadius.circular(borderRadius!),
          ),

          //========في حالة الضغط اظهار خطاء=======================
          focusedErrorBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.red, width: 1),
            borderRadius: borderRadius == null
                ? BorderRadius.circular(0)
                : BorderRadius.circular(borderRadius!),
          ),
          errorStyle: TextStyle(color: Colors.red)),
    );
  }
}
