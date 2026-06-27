import 'package:eaqarat/Helper/Constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

Widget orderCard({
  required title,
  required subtitle,
  VoidCallback? onCallClick,
  VoidCallback? onWhatssAppClick,
  VoidCallback? onDeleteClick
}) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
            sizedBoxH10(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    if (onDeleteClick != null)
                      IconButton(onPressed: onDeleteClick, icon: Icon(Icons.delete_outline,color: Colors.red,)),
                    if (onCallClick != null)
                      InkWell(
                        onTap: onCallClick,
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.blue,
                            ),
                            // color: Colors.blue,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              children: [
                                Image.asset('assets/image/phone-call.png'),
                                sizedBoxw5(),
                                Text('اتصل'),
                              ],
                            ),
                          ),
                        ),
                      ),
                    sizedBoxw5(),
                    if (onWhatssAppClick != null)
                      InkWell(
                        onTap: onWhatssAppClick,
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.green,
                            ),
                            // color: Colors.green,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              children: [
                                Image.asset('assets/image/whatsapp.png'),
                                sizedBoxw5(),
                                Text('واتساب'),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
