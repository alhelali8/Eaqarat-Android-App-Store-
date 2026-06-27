import 'package:eaqarat/Helper/Constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Detailes_real_satatus({
  required String space,
  required String build_space,
  required String rooms,
  required String property,
  required String holes,
  required String tolls,
  required String insied,
  required String last_room,
  required String files1,
  required String files2,
}) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'تفاصيل الاعلان',
          style: TextStyle(
            fontSize: 20,
          ),
        ),
        sizedBoxH10(),
        Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'المساحه',
                style: TextStyle(fontSize: 15),
              ),
              Text(
                space,
                style: TextStyle(fontSize: 15),
              ),
            ],
          ),
        ),
        sizedBoxH10(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'مساحة البناء',
              style: TextStyle(fontSize: 15),
            ),
            Text(
              build_space,
              style: TextStyle(fontSize: 15),
            ),
          ],
        ),
        sizedBoxH10(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'الغرف',
              style: TextStyle(fontSize: 15),
            ),
            Text(
              rooms,
              style: TextStyle(fontSize: 15),
            ),
          ],
        ),
        sizedBoxH10(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'عدد الشقق',
              style: TextStyle(fontSize: 15),
            ),
            Text(
              property,
              style: TextStyle(fontSize: 15),
            ),
          ],
        ),
        sizedBoxH10(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'الصالات',
              style: TextStyle(fontSize: 15),
            ),
            Text(
              holes,
              style: TextStyle(fontSize: 15),
            ),
          ],
        ),
        sizedBoxH10(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'دورات المياه',
              style: TextStyle(fontSize: 15),
            ),
            Text(
              tolls,
              style: TextStyle(fontSize: 15),
            ),
          ],
        ),
        sizedBoxH10(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'درج داخلي ',
              style: TextStyle(fontSize: 15),
            ),
            Text(
              insied,
              style: TextStyle(fontSize: 15),
            ),
          ],
        ),
        sizedBoxH10(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'غرفة سايق',
              style: TextStyle(fontSize: 15),
            ),
            Text(
              last_room,
              style: TextStyle(fontSize: 15),
            ),
          ],
        ),
        sizedBoxH10(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'الواجهة ',
              style: TextStyle(fontSize: 15),
            ),
            Text(
              '20',
              style: TextStyle(fontSize: 15),
            ),
          ],
        ),
        sizedBoxH10(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'الحي ',
              style: TextStyle(fontSize: 15),
            ),
            Text(
              '20',
              style: TextStyle(fontSize: 15),
            ),
          ],
        ),
      ],
    ),
  );
}
