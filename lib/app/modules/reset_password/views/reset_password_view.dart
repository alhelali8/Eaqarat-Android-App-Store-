import 'package:eaqarat/Helper/ColorsApp.dart';
import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/Helper/WidgetShareApp/WidgetShareApp.dart';
import 'package:eaqarat/Helper/WidgetShareApp/myTextFieldUnder.dart';
import 'package:eaqarat/Helper/WidgetShareApp/my_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:eaqarat/app/modules/reset_password/controllers/reset_password_controller.dart';

class ResetPasswordView extends GetView<ResetPasswordController> {
  final String phone;

  ResetPasswordView(this.phone);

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
            'تغيير كلمة المرور',
            color: ColorApp.second,
            size: fontSize35,
          ),
          sizedBoxH20(),
          Obx(() => MyTextFieldUnder(
                hint: ' كلمة المرور',
                obscureText: true,
                maxLines: 1,
                isEnable: !controller.isLoading,
                onChange: (v) => controller.password = v,
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgPicture.asset(
                    'assets/image/lock_off_pass.svg',
                  ),
                ),
              )),
          sizedBoxH20(),
          Obx(() => MyTextFieldUnder(
                hint: 'تأكيد كلمة المرور',
                obscureText: true,
                maxLines: 1,
                isEnable: !controller.isLoading,
                onChange: (v) => controller.confirmPassword = v,
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgPicture.asset(
                    'assets/image/lock.svg',
                  ),
                ),
              )),
          sizedBoxH20(),
          Obx(
            () => MyElevatedButton(
                text: 'تغير كلمة المرور',
                onPressed: controller.isLoading
                    ? null
                    : () => controller.resetPassword(phone)),
          ),
          sizedBoxH20(),
        ],
      ),
    ));
  }
}
