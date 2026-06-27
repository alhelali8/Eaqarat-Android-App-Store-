import 'package:flutter/material.dart';
import 'package:get/get.dart';

SliderImage({
 required List<String> ImageList
}) {
  return Container(
    width: double.infinity,
    height: 300,
    child: Image.asset(
      ImageList.first,
      fit: BoxFit.cover,
    ),
  );
}
