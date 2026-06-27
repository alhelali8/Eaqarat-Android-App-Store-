import 'package:eaqarat/Helper/ColorsApp.dart';
import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/Helper/WidgetShareApp/WidgetShareApp.dart';
import 'package:eaqarat/Helper/WidgetShareApp/my_elevated_button.dart';
import 'package:eaqarat/Helper/WidgetShareApp/myTextFieldUnder.dart';
import 'package:eaqarat/app/modules/home/views/component/area_search_delegate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:eaqarat/app/modules/register/controllers/register_controller.dart';

class RegisterView extends GetView<RegisterController> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){ FocusScope.of(context).requestFocus(FocusNode()); },
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ListView(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                Image.asset("assets/image/logoapp1.png"),
                  An.text('حساب جديد', size: fontSize25,fontWeight: FontWeight.w400),
                  sizedBoxH10(),
                ],
              ),
              sizedBoxH20(),
              Obx(
                () => MyTextFieldUnder(
                  hint: 'الاسم',
                  maxLines: 1,
                  isEnable: !controller.isLoading,
                  errorText: controller.isNameValid ? null : 'اسم المستخدم غير كافي',
                  onChange: (v) => controller.name = v,
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SvgPicture.asset(
                      'assets/image/Avatar-1.svg',
                    ),
                  ),
                ),
              ),
              sizedBoxH20(),
              Obx(
                () => MyTextFieldUnder(
                  hint: 'رقم الهاتف',
                  maxLines: 1,
                  isEnable: !controller.isLoading,
                  textInputType: TextInputType.phone,
                  errorText:
                      controller.isPhoneValid ? null : 'رقم الهاتف غير كافي',
                  onChange: (v) => controller.phone = v,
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
                () => MyTextFieldUnder(
                  hint: 'البريد الاكتروني',
                  maxLines: 1,
                  textInputType:TextInputType.emailAddress,
                  isEnable: !controller.isLoading,
                  errorText: controller.isEmailValid ? null : 'البريد الاكتروني غير كافي',
                  onChange: (v) => controller.email = v,
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SvgPicture.asset('assets/image/email.svg'),
                  ),
                ),
              ),
              sizedBoxH20(),
              Obx(
                () => MyTextFieldUnder(
                  hint: 'كلمة المرور',
                  isEnable: !controller.isLoading,
                  textInputType: TextInputType.visiblePassword,
                  obscureText: true,
                  maxLines: 1,
                  errorText: controller.isPasswordValid ? null : 'كلمة المرور غير كافية',
                  onChange: (v) => controller.password = v,
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SvgPicture.asset('assets/image/lock.svg'),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 25),
                child: GestureDetector(
                  onTap: () async {
                    final result = await showSearch(
                        context: context,
                        delegate: AreaSearchDelegate(controller.areas));

                    if (result != null) controller.changeArea(result);
                  },
                  child: Container(
                    height: 55,
                    width: Get.width,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.black54),
                        color: Colors.white12),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 20,
                        ),
                        SvgPicture.asset('assets/image/location.svg'),
                        SizedBox(
                          width: 20,
                        ),
                        Text('المنطقة'),
                        Spacer(),
                        Obx(
                          () => Text(
                            controller.areas
                                    .firstWhereOrNull(
                                        (e) => e.id == controller.area)
                                    ?.name ??
                                'اضغط لاختيار منطقة',
                            style: TextStyle(
                                fontWeight: FontWeight.w300, fontSize: 13),
                          ),
                        ),
                        SizedBox(
                          width: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              sizedBoxH20(),
              ValueBuilder<int?>(
                  onUpdate: (v) => controller.userType = v,
                  builder: (value, update) => Column(
                        children: [
                          DropdownButton<int>(
                            isExpanded: true,
                            hint: Text('نوع الحساب'),
                            items: [
                              DropdownMenuItem(
                                child: Text('مستخدم عادي'),
                                value: 0,
                              ),
                              DropdownMenuItem(
                                child: Text('مالك عقار'),
                                value: 1,
                              ),
                              /*DropdownMenuItem(
                                child: Text('مسوق'),
                                value: 2,
                              ),*/
                            ],
                            value: value,
                            onChanged: update,
                          ),
                          SizedBox(height: 20,),
                          if (value == 1 || value == 2)
                            Column(
                              children: [
                                Obx(
                                  () => MyTextFieldUnder(
                                    hint: 'رقم المعلن العقاري',
                                    isEnable: !controller.isLoading,
                                    textInputType: TextInputType.number,
                                    errorText: controller
                                            .isRealEstateAdvertiserNumberValid
                                        ? null
                                        : 'رقم المعلن العقاري غير كافي',
                                    onChange: (v) =>
                                        controller.realEstateAdvertiserNumber = v,
                                  ),
                                ),
                                sizedBoxH20(),
                                sizedBoxH20(),
                                Obx(
                                  () => MyTextFieldUnder(
                                    hint: 'اسم الشركة',
                                    isEnable: !controller.isLoading,
                                    errorText: controller.isFacilityValid
                                        ? null
                                        : 'اسم الشركة غير كافية',
                                    onChange: (v) => controller.facilityName = v,
                                    prefixIcon: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: SvgPicture.asset(
                                          'assets/image/lock.svg'),
                                    ),
                                  ),
                                ),
                              ],
                            )
                        ],
                      )),
              sizedBoxH20(),
              Obx(
                () => MyElevatedButton(
                  text: 'انشاء حساب',
                  onPressed: controller.isLoading ? null : controller.register,
                ),
              ),
              sizedBoxH20(),
              An.text(
                'هل لديك حساب بالفعل',
                size: fontSize16,
                fontWeight: fontBold,
              ),
              sizedBoxH10(),
              InkWell(
                  onTap: Get.back,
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
                        'تسجيل دخول',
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
              SizedBox(
                height: 50,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
