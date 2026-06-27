import 'package:eaqarat/Helper/ColorsApp.dart';
import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/Helper/WidgetShareApp/WidgetShareApp.dart';
import 'package:eaqarat/Helper/WidgetShareApp/myTextFieldUnder.dart';
import 'package:eaqarat/Helper/WidgetShareApp/my_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../controllers/forget_password_controller.dart';

class ForgetPasswordView extends GetView<ForgetPasswordController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            An.text(
              'نسيت كلمة المرور',
              color: ColorApp.second,
              size: fontSize35,
            ),
            sizedBoxH20(),
            An.text(
              'أدخل رقم هاتفك. ستتلقى رمزًا لإنشاء كلمة مرور جديدة',
              size: fontSize16,
            ),
            sizedBoxH20(),
            Obx(
              () => MyTextFieldUnder(
                hint: 'رقم الهاتف',
                onChange: (v) => controller.phone = v,
                isEnable: !controller.isLoading,
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgPicture.asset(
                    'assets/image/mobile.svg',
                  ),
                ),
              ),
            ),
            sizedBoxH20(),
            Obx(
              () => MyElevatedButton(
                text: 'إعادة تعيين',
                onPressed:
                    controller.isLoading ? null : controller.forgetPassword,
              ),
            ),
            sizedBoxH20(),
          ],
        ),
      ),
    );
  }
}
