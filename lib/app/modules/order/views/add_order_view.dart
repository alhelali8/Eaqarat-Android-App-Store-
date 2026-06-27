import 'package:eaqarat/Helper/WidgetShareApp/myTextFieldOutline.dart';
import 'package:eaqarat/Helper/WidgetShareApp/my_elevated_button.dart';
import 'package:eaqarat/app/modules/order/controllers/add_order_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddOrderView extends GetView<AddOrderController> {
  const AddOrderView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('بيانات الطلب الجديد'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(
                height: 120,
              ),
              MyTextFieldOutline(
                controller: controller.phoneController,
                maxLines: 1,
                textInputType: TextInputType.phone,
                hint: 'رقم الهاتف',
              ),
              SizedBox(
                height: 20,
              ),
              MyTextFieldOutline(
                controller: controller.textController,
                textInputType: TextInputType.multiline,
                maxLines: 5,
                hint: 'الوصف',
              ),
              SizedBox(
                height: 20,
              ),
              Obx(() => MyElevatedButton(
                  text: 'إضافة الطلب',
                  onPressed:
                      controller.isLoading ? null : controller.addOrder)),
            ],
          ),
        ),
      ),
    );
  }
}
