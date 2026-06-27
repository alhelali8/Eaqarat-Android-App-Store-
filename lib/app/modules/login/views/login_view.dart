import 'package:eaqarat/Helper/ColorsApp.dart';
import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/Helper/WidgetShareApp/WidgetShareApp.dart';
import 'package:eaqarat/Helper/WidgetShareApp/my_link_button.dart';
import 'package:eaqarat/Helper/WidgetShareApp/myTextFieldUnder.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:eaqarat/app/modules/login/controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 50),
                Image.asset("assets/image/logoapp1.png"),
                const SizedBox(height: 20),
                An.text('تسجيل دخول', size: fontSize25, fontWeight: FontWeight.bold),
                const SizedBox(height: 50),
                Obx(() => MyTextFieldUnder(
                      hint: 'رقم الهاتف',
                      maxLines: 1,
                      onChange: (v) => controller.phone = v,
                      isEnable: !controller.isLoading,
                      errorText: controller.isPhoneValid
                          ? null
                          : 'رقم الهاتف غير كافي',
                      textInputType: TextInputType.phone,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SvgPicture.asset(
                          'assets/image/mobile.svg',
                        ),
                      ),
                    )),
                const SizedBox(height: 30),
                Obx(
                  () => MyTextFieldUnder(
                    hint: 'كلمة المرور',
                    isEnable: !controller.isLoading,
                    onChange: (v) => controller.password = v,
                    maxLines: 1,
                    textInputType: TextInputType.visiblePassword,
                    obscureText: true,
                    errorText: controller.isPasswordValid
                        ? null
                        : 'كلمة السر غير كافية',
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SvgPicture.asset('assets/image/lock.svg'),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                MyLinkButton(
                  text: 'نسيت كلمة المرور',
                  onPressed: () {
                    Get.toNamed(Routes.FORGET_PASSWORD);
                  },
                ),
                SizedBox(height: 10,),
                const SizedBox(height: 20),
                Obx(() => An.buttonElevated(
                      name: "تسجيل",
                      width: An.widthQuery(),
                      height: 60,
                      radius: 10,
                      fontSize: fontSize20,
                      fontFamily: fontFamily,
                      onPressed: controller.isLoading ? null : controller.login,
                    )),
                const SizedBox(height: 30),
                An.text(
                  'ليس لديك حساب بالفعل',
                  size: fontSize16,
                  fontWeight: fontBold,
                ),
                InkWell(
                    onTap: () {
                      Get.toNamed(Routes.REGISTER);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 2,
                          width: 75,
                          color: ColorApp.second,
                        ),
                        sizedBoxw5(),
                        An.text(
                          'انشاء حساب',
                          color: ColorApp.second,
                          size: fontSize15,
                          fontWeight: fontBold,
                        ),
                        sizedBoxw5(),
                        Container(
                          height: 2,
                          width: 75,
                          color: ColorApp.second,
                        ),
                      ],
                    )),

                // الدخول كزائر
                const SizedBox(height: 20),
                TextButton(onPressed: controller.skipLogin, child: An.text('الدخول كزائر',size: fontSize17,fontWeight: FontWeight.bold)),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
