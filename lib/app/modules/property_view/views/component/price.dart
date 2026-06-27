import 'package:eaqarat/Helper/Constants.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

Price(
    int price,
    ) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      color: Colors.blue,
    ),
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'السعر',
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
            ),
          ),
          SizedBox(
            width: 20,
          ),
          Row(
            children: [
              Text(
                NumberFormat.decimalPattern().format(price),
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              Text(
                ' ريال',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              SizedBox(
                width: 20,
              ),
            ],
          )
        ],
      ),
    ),
  );
}
