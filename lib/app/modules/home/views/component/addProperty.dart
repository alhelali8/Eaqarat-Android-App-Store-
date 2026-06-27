import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/app/modules/items_list/controllers/items_list_controller.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/domain/entity/user_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

addProperty(UserData? userData) => Get.defaultDialog(
      title: 'اضافة',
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
              onTap: () {
                Get.toNamed(Routes.PROPERTY_ADD);
              },
              title: Text('إضافة إعلان عقاري'),
              subtitle: Text('اعرض عقار للبيع أو التأجير'),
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
              onTap: () {
                Get.toNamed(Routes.ADD_ORDER);
              },
              title: Text('اضافة طلب جديد'),
              subtitle: Text('سجل طلبك إذا لم تجده في العقارات المعروضة لدينا'),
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
              onTap: () {
                Get.toNamed(Routes.addService);
              },
              title: Text('اضافة خدمات عفارية'),
              subtitle: Text('اضافة خدمة عقارية جديدة'),
              leading: CircleAvatar(
                child: SvgPicture.asset(
                  'assets/image/icon_01.svg',
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
