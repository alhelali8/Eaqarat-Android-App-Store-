import 'package:eaqarat/Helper/ColorsApp.dart';
import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/Helper/WidgetShareApp/WidgetShareApp.dart';
import 'package:eaqarat/Helper/WidgetShareApp/myTextFieldUnder.dart';
import 'package:eaqarat/Helper/WidgetShareApp/my_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:eaqarat/app/modules/otp/controllers/otp_controller.dart';

class OtpView extends GetView<OtpController> {
  final bool isForgetPassword;
  final String phoneNumber;

  OtpView(this.phoneNumber, this.isForgetPassword);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 100,
            ),
            An.text(
              'التحقق',
              color: ColorApp.second,
              size: fontSize35,
            ),
            sizedBoxH20(),
            An.text(
                'أدخل الرمز المكون من 6 أرقام الذي تلقيته في رسالة نصية قصيرة على $phoneNumber',
                size: fontSize16,
                maxLines: 2,
                textAlign: TextAlign.center),
            sizedBoxH20(),
            Obx(
              () => MyTextFieldUnder(
                hint: 'رمز التحقق',
                textInputType: TextInputType.number,
                onChange: (v) => controller.smsCode = v,
                isEnable: !controller.isLoading,
                errorText:
                    !controller.isCodeValid ? 'رمز التحقق غير كافي' : null,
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
                text: 'تأكيد',
                onPressed: controller.isLoading
                    ? null
                    : () => controller.verify( isForgetPassword, phoneNumber),
              ),
            ),
            sizedBoxH20(),
            Obx(
              () => TextButton(
                onPressed: controller.isSendCodeAgainAvailable
                    ? () => controller.resendCode(phoneNumber)
                    : null,
                child: Text(' إعادة ارسال'),
              ),
            ),
          ],
        ),
      ),
    ));
  }
}
