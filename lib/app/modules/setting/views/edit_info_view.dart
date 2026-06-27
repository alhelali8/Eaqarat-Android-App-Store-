import 'dart:io';

import 'package:eaqarat/app/modules/setting/controllers/edit_info_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditInfoView extends GetView<EditInfoController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('تعديل البيانات'),
        centerTitle: true,
      ),
      body: Obx(
        () => controller.isLoading
            ? Center(
                child: CircularProgressIndicator.adaptive(),
              )
            : controller.account == null
                ? Center(
                    child: TextButton(
                      child: Text('يبدو أنه لا يوجد بيانات , حاول مرة أخري'),
                      onPressed: controller.getAccount,
                    ),
                  )
                : SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: _openImagePicker,
                            child: Obx(
                              () => controller.account!.img.isEmpty
                                  ? Icon(
                                      Icons.person_rounded,
                                      size: 100,
                                    )
                                  : controller.image != null
                                      ? CircleAvatar(
                                          radius: 50,
                                          backgroundImage: FileImage(
                                              File(controller.image!)))
                                      : CircleAvatar(
                                          radius: 50,
                                          backgroundImage: NetworkImage(
                                              controller.account!.img),
                                        ),
                            ),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          TextFormField(
                            initialValue: controller.account!.name,
                            onChanged: (v) => controller.name = v,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              labelText: 'الاسم',
                            ),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          if (controller.account!.facilityName.isNotEmpty)
                            TextFormField(
                              initialValue: controller.account!.facilityName,
                              onChanged: (v) => controller.facilityName = v,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                labelText: 'اسم الشركة',
                              ),
                            ),
                          SizedBox(
                            height: 15,
                          ),
                          if (controller
                              .account!.realEstateAdvertiserNumber.isNotEmpty)
                            TextFormField(
                              initialValue: controller
                                  .account!.realEstateAdvertiserNumber,
                              onChanged: (v) => controller
                                  .account!.realEstateAdvertiserNumber = v,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                labelText: 'رقم المعلن العقاري',
                              ),
                            ),
                          SizedBox(
                            height: 15,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: MaterialButton(
                              color: Colors.blue,
                              minWidth: Get.width,
                              onPressed: controller.setAccount,
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Text(
                                  'حفظ',
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 16),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
      ),
    );
  }

  void _openImagePicker() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      controller.setImage(image.path);
    }
  }
}
