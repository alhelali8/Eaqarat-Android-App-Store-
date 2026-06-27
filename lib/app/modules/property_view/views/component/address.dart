import 'package:eaqarat/Helper/Constants.dart';
import 'package:flutter/material.dart';

Address({
  required String address,

}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(Icons.location_on),
      sizedBoxw5(),
      Text(
      address  ,
        style: TextStyle(
          fontSize: 12,
        ),
      ),
    ],
  );
}
