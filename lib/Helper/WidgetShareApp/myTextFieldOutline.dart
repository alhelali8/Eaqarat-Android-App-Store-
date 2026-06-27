import 'dart:core';
import 'package:flutter/material.dart';

import '../Constants.dart';

class MyTextFieldOutline extends StatelessWidget {
  final String? hint;
  final String? labelText;
  final String? initialvalue;
  final IconData? prefixIcon;
  final TextEditingController? controller;
  final bool obscureText;
  final TextInputAction? textInputAction;
  final TextInputType textInputType;
  final Color? colorfill;
  final Color? colorborder;
  final int? maxLines;
  final int? maxLength;
  final IconData? suffixIcon;
  final VoidCallback? onTapSuffixIcon;
  final ValueChanged<String>? onChanged;
  final bool? filled;
  final double? borderRadius;

  final String? errorText;

  MyTextFieldOutline(
      {this.maxLength,
      this.onChanged,
      this.hint,
      this.errorText,
      this.labelText,
      this.initialvalue,
      this.prefixIcon,
      this.controller,
      this.obscureText = false,
      this.textInputAction,
      this.textInputType = TextInputType.text,
      this.colorfill,
      this.colorborder,
      this.maxLines,
      this.suffixIcon,
      this.onTapSuffixIcon,
      this.filled,
      this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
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
                    icon: Icon(suffixIcon),
                    onPressed: onTapSuffixIcon,
                  ),
            hintText: hint,
            hintStyle: TextStyle(fontSize: fontSize15),
            labelText: labelText,
            labelStyle: TextStyle(fontSize: fontSize15),
            prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
            filled: filled == null ? false : true,
            fillColor: colorfill == null ? colorfill : colorfill,

            //========في حالة الظهور العادي=======================
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                  color: colorborder == null ? Colors.grey : colorborder!,
                  width: 0.5),
              borderRadius: borderRadius == null
                  ? BorderRadius.circular(0)
                  : BorderRadius.circular(borderRadius!),
            ),

            //============في حالة الطغط تظهر هذا التاثيرات
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.blueAccent, width: 1),
              borderRadius: borderRadius == null
                  ? BorderRadius.circular(0)
                  : BorderRadius.circular(borderRadius!),
            ),

            //========في حالة اظهار خطاء=======================
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 1),
              borderRadius: borderRadius == null
                  ? BorderRadius.circular(0)
                  : BorderRadius.circular(borderRadius!),
            ),

            //========في حالة الضغط اظهار خطاء=======================
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 1),
              borderRadius: borderRadius == null
                  ? BorderRadius.circular(0)
                  : BorderRadius.circular(borderRadius!),
            ),
            errorStyle: TextStyle(color: Colors.red)),
      ),
    );
  }
}
