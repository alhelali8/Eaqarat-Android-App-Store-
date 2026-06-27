import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/Helper/launch_whatsapp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

Widget Info({
  required String name,
  required String img,
  required bool isVerifiedAccount,
  required String phoneNumber,
  required String whatsappNumber,
}) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'معلومات المعلن ',
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
        ),
      ),
      sizedBoxH10(),
      Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: Get.theme.primaryColor,
                backgroundImage: img.isNotEmpty
                    ? NetworkImage(
                        img,
                      )
                    : null,
              ),
              sizedBoxH10(),
              if (isVerifiedAccount)
                Container(
                  decoration: BoxDecoration(
                    color: Colors.green,
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'حساب موثق',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              sizedBoxH10(),
              Text(name),
              sizedBoxH10(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () => launchPhone(phoneNumber),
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
                  sizedBoxw10(),
                  InkWell(
                    onTap: () => launchWhatsapp(whatsappNumber),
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
        ),
      ),
    ],
  );
}
