import 'package:flutter/material.dart';

marketerCard({
  required String image,
  required String name,
  required VoidCallback onTap,
  VoidCallback? onFollowClick,
  bool? isFollow,
}) {
  return Card(
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(

        title: Text(name),
        leading: CircleAvatar(
          radius: 30.0,
          backgroundImage: NetworkImage(image),
          backgroundColor: Colors.transparent,
        ),
        trailing: isFollow == null
            ? SizedBox()
            : ElevatedButton(
                onPressed: onFollowClick,
                child: Text(
                  isFollow ? 'الغاء متابعة' : 'تابع ',
                  style: TextStyle(color: Colors.white),
                ),
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(Colors.blue),
                ),
              ),
        onTap: onTap,
      ),
    ),
  );
}
