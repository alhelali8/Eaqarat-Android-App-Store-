import 'package:flutter/material.dart';

SettingCard({
  required String title,
  required Widget cardIcon,
  required VoidCallback onPressed,
}) {
  return Container(
    color: Colors.white,
    child: InkWell(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListTile(
          title: Text(
            title,
            style: TextStyle(
              fontSize: 17,
            ),
          ),
          leading: Container(
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: cardIcon,
            ),
          ),
          trailing: Icon(Icons.arrow_forward_ios),
        ),
      ),
    ),
  );
}
