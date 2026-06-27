import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/Helper/WidgetShareApp/WidgetShareApp.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

ButtonGroup({
  required VoidCallback orderClick,
  required VoidCallback offerClick,
  VoidCallback? mazzadClick,
  required VoidCallback rahanClick,
}) {
  return Container(
    child: Row(
      children: [
        sizedBoxw10(),
        Column(
          children: [
            MyButton(
              icon: 'assets/image/icon__02.svg',
              text: 'المزاد',
              color: Color(0xFFFAEE5A),
              onPressed: mazzadClick,
            ),
            sizedBoxH10(),
            MyButton(
              icon: '',
              text: 'رهن بتمويل',
              color: Color(0xFF707070),
              onPressed: rahanClick,
            ),
          ],
        ),
        Expanded(child: Container()),
        Column(
          children: [
            MyButton(
              icon: 'assets/image/pin.svg',
              text: 'الطلبات',
              color: Color(0xFF780606),
              onPressed: orderClick,
            ),
            sizedBoxH10(),
            MyButton(
              icon: 'assets/image/icon__01.svg',
              text: 'العروض',
              color: Color(0xFFECC975),
              onPressed: offerClick,
            ),
          ],
        ),
        sizedBoxw10(),
      ],
    ),
  );
}

MyButton({
  required String icon,
  required String text,
  required Color color,
  VoidCallback? onPressed,
}) {
  return InkWell(
    onTap: onPressed,
    child: Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black,
            blurRadius: 20,
            spreadRadius: 2
          ),
        ],
        border: Border.all(
          width: 5,
          color: color,
        ),
        borderRadius: BorderRadius.circular(45),
      ),
      child: CircleAvatar(
        radius: 40,
        backgroundColor: Colors.white,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              (icon == '')
                  ? SizedBox.shrink()
                  : SvgPicture.asset(
                      icon,
                      width: 30,
                    ),
              sizedBoxH10(),
              An.text(
                text,
                size: 12,
                color: Color(0xff780606),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
