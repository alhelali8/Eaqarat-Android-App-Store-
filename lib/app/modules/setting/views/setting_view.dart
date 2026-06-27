import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/Helper/share_text.dart';
import 'package:eaqarat/app/modules/setting/views/component/setting_card.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:eaqarat/app/modules/setting/controllers/setting_controller.dart';

class SettingView extends GetView<SettingController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text('الاعدادات'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Obx(
          () => controller.isLoading
              ? Center(
                  child: CircularProgressIndicator.adaptive(),
                )
              : controller.appInfo == null
                  ? Center(
                      child: TextButton(
                        child: Text('يبدو أنه لا يوجد بيانات , حاول مرة أخري'),
                        onPressed: controller.getAppInf,
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            SettingCard(
                              title: 'تعديل البيانات',
                              cardIcon: Icon(
                                Icons.edit,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                if (controller.isLoggedIn) {
                                  Get.toNamed(Routes.EDIT_ACCOUNT);
                                } else {
                                  Get.defaultDialog(
                                      title: 'تسجيل دخول مطلوب',
                                      middleText: 'يجب تسجيل الدخول أولا ',
                                      textConfirm: 'حسنا',
                                      textCancel: 'لاحقا',
                                      onConfirm: () =>
                                          Get.toNamed(Routes.LOGIN),
                                      onCancel: () => Get.back(),
                                      confirmTextColor: Colors.white);
                                }
                              },
                            ),
                            SettingCard(
                              title: 'مشاركة التطبيق',
                              cardIcon: Icon(
                                Icons.share,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                shareText(controller.appInfo!.name, '');
                              },
                            ),
                            SettingCard(
                              title: 'الشروط والاحكام',
                              cardIcon: Icon(
                                Icons.book,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                Get.dialog(AlertDialog(
                                  content: SizedBox(
                                    height: Get.height * .8,
                                    width: Get.width,
                                    child: SingleChildScrollView(
                                      child:
                                          Text(controller.appInfo!.conditions),
                                    ),
                                  ),
                                ));
                              },
                            ),
                            SettingCard(
                              title: 'من نحن',
                              cardIcon: Icon(
                                Icons.info,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                Get.dialog(AlertDialog(
                                  content: SizedBox(
                                    height: Get.height * .8,
                                    width: Get.width,
                                    child: SingleChildScrollView(
                                      child: Text(controller.appInfo!.about),
                                    ),
                                  ),
                                ));
                              },
                            ),
                            SettingCard(
                              title: 'تغيير اللغة',
                              cardIcon: Icon(
                                Icons.language,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                Get.defaultDialog(
                                    title: 'تنبيه',
                                    middleText:
                                        'في الوقت الحالي لا ندعم غير اللفة العربية ترقب تحديث لدعم لغات اكثر',
                                    textConfirm: 'حسنا',
                                    confirmTextColor: Colors.white,
                                    onConfirm: Get.back);
                              },
                            ),
                            SettingCard(
                              title: 'تسجيل خروج',
                              cardIcon: Icon(
                                Icons.logout,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                Get.defaultDialog(
                                    title: 'تنبيه',
                                    middleText:
                                    'هل أنت متأكد من أنك تريد تسجيل الخروج',
                                    textConfirm: 'نعم',
                                    textCancel: 'لا',
                                    confirmTextColor: Colors.white,
                                    onConfirm: controller.logout);
                              },
                            ),
                          ],
                        ),
                        sizedBoxH10(),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            'تواصل مع ادارة التطبيق',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        sizedBoxH10(),
                        Container(
                          height: 100,
                          width: Get.width,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                              color: Colors.grey,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Text(
                              controller.appInfo!.contact,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontWeight: FontWeight.w700, fontSize: 16),
                            ),
                          ),
                        )
                      ],
                    ),
        ),
      ),
    );
  }
}
