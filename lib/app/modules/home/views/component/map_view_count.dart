import 'package:eaqarat/Helper/Constants.dart';
import 'package:flutter/material.dart';

MapViewCount({
  required int count,
}) {
  return Padding(
    padding: const EdgeInsets.only(right: 10),
    child: Container(
      alignment: Alignment.topRight,
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: Container(
          height: 40,
          width: 60,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(5),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 5,
                blurRadius: 7,
                offset: Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(5.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/image/map_view_icon.png'),
                sizedBoxw5(),
                Container(
                  child: Text(
                    count.toString(),
                    style: TextStyle(
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
