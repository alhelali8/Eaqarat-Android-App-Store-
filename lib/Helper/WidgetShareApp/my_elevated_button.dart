import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/Helper/WidgetShareApp/WidgetShareApp.dart';
import 'package:flutter/material.dart';

MyElevatedButton({
required  VoidCallback? onPressed,
  required String text,
}) =>
    SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: onPressed,
        child: An.text(
          text,
          color: Colors.white,
          size: fontSize16,
          fontWeight: fontBold,
        ),
      ),
    );
