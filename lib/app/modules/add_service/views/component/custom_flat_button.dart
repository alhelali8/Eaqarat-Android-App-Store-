import 'package:eaqarat/Helper/Constants.dart';
import 'package:flutter/material.dart';

Widget customFlatButton(
    {required String title, IconData? icon,
    required VoidCallback onClick,
    Color? iconColor}) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Container(
      child: Column(
        children: [
          GestureDetector(
            onTap: onClick,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  color: Colors.grey,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    sizedBoxH10(),
                    Icon(icon, color: iconColor),
                    sizedBoxH10(),
                    Text(title),
                    sizedBoxH10(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
