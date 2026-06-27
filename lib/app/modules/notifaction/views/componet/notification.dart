import 'package:eaqarat/Helper/Constants.dart';
import 'package:flutter/material.dart';

notification({
  required String notificationBody,
  required String notificationTitle,
  required String notificationTime,
  required String notificationDate,
}) =>
    Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.notifications,
                  color: Colors.blue,
                ),
                Text(
                  notificationTitle,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              notificationBody,
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  notificationDate,
                  style: TextStyle(
                    color: Colors.blue,
                  ),
                ),
                sizedBoxw5(),
                Text(
                  notificationTime,
                  style: TextStyle(
                    color: Colors.blue,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
