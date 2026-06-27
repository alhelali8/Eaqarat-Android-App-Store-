import 'package:eaqarat/Helper/Constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

services() => Get.defaultDialog(
    title: 'الخدمات',
    content: Column(
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey,
            ),
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
          ),
          child: ListTile(
            title: Text('العروض الخليجية'),
            leading: CircleAvatar(
              child: SvgPicture.asset(
                'assets/image/icon_01.svg',
                color: Colors.white,
              ),
            ),
          ),
        ),
        sizedBoxH10(),
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey,
            ),
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
          ),
          child: ListTile(
            title: Text('العروض العربية'),
            leading: CircleAvatar(
              child: SvgPicture.asset(
                'assets/image/icon_02.svg',
                color: Colors.white,
              ),
            ),
          ),
        ),
        sizedBoxH10(),
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey,
            ),
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
          ),
          child: ListTile(
            title: Text('العروض العالمية'),
            leading: CircleAvatar(
              child: SvgPicture.asset(
                'assets/image/icon_03.svg',
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    ));
