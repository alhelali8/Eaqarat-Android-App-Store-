import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/Helper/WidgetShareApp/WidgetShareApp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

MyLinkButton({
  required String text,
  required void Function() onPressed,
}) =>
    InkWell(
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        child: An.text(
          text,
          size: fontSize16,
          fontWeight: fontBold,
        ),
      ),
    );
