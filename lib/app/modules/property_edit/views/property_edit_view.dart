import 'dart:io';
import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/app/modules/home/controllers/home_controller.dart';
import 'package:eaqarat/app/modules/property_add/views/component/custom_flat_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:eaqarat/domain/entity/category.dart';
import 'package:eaqarat/app/modules/property_edit/controllers/property_edit_controller.dart';

class PropertyEditView extends GetView<PropertyEditController> {
  final _homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('تعديل الاعلان'),
        centerTitle: true,
      ),
      body: Obx(
        () => controller.isLoading
            ? Center(
                child: CircularProgressIndicator.adaptive(),
              )
            : controller.adDetails == null
                ? Center(
                    child: TextButton(
                      child: Text('لا يوجد معلومات لعرضها اضغط لاعادة التحميل'),
                      onPressed: controller.getAdDetails,
                    ),
                  )
                : SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 20,
                        ),
                        _buildOldImageSection(),
                        SizedBox(
                          height: 20,
                        ),
                        _buildNewImageSection(),
                        SizedBox(
                          height: 20,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            customFlatButton(
                                title: 'اضافة صورة',
                                icon: Icons.add_a_photo,
                                onClick: _openCamera),
                            customFlatButton(
                                title: 'اضافة صور',
                                icon: Icons.photo_size_select_actual_outlined,
                                onClick: _openGallery),
                          ],
                        ),
                        _buildPriceSection(),
                        _propertyTypeSection(),
                        ..._buildOptionsSection(),
                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width,
                            child: ElevatedButton(
                              style: ButtonStyle(
                                padding: MaterialStateProperty.all(
                                    EdgeInsets.all(15)),
                              ),
                              onPressed: controller.isLoading
                                  ? null
                                  : controller.showConfirmDialog,
                              child: Text('حفظ التعديلات'),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
      ),
    );
  }

  Widget _buildOldImageSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: SizedBox(
        height: 100,
        child: Obx(
          () => ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.adDetails!.images.length,
            itemBuilder: (_, index) => Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () => controller.remoteOldImage(
                    controller.adDetails!.images.keys.toList()[index]),
                child: Image.network(
                  controller.adDetails!.images.values.toList()[index],
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildOptionsSection() {
    return [
      sizedBoxH5(),
      Row(
        children: [
          Expanded(
              child: ValueBuilder<bool?>(
                  initialValue: controller.adDetails!.carEntrance == 1,
                  onUpdate: (v) => controller.isCarEntranceExist = v!,
                  builder: (value, update) => CustomCheckboxListTile(
                        label: 'مدخل سيارة',
                        isSelected: value!,
                        onChanged: update,
                      ))),
          Expanded(
              child: ValueBuilder<bool?>(
                  initialValue: controller.adDetails!.driverRoom == 1,
                  onUpdate: (v) => controller.isDriverRoomExist = v!,
                  builder: (value, update) => CustomCheckboxListTile(
                        label: 'غرفة سائق',
                        isSelected: value!,
                        onChanged: update,
                      ))),
        ],
      ),
      sizedBoxH5(),
      Row(
        children: [
          Expanded(
              child: ValueBuilder<bool?>(
                  initialValue: controller.adDetails!.maidRoom == 1,
                  onUpdate: (v) => controller.isMaidRoomExist = v!,
                  builder: (value, update) => CustomCheckboxListTile(
                        label: 'غرفة خادمة',
                        isSelected: value!,
                        onChanged: update,
                      ))),
          Expanded(
              child: ValueBuilder<bool?>(
                  initialValue: controller.adDetails!.swimmingPool == 1,
                  onUpdate: (v) => controller.isSwimmingPoolExist = v!,
                  builder: (value, update) => CustomCheckboxListTile(
                        label: 'مسبح',
                        isSelected: value!,
                        onChanged: update,
                      ))),
        ],
      ),
      sizedBoxH5(),
      Row(
        children: [
          Expanded(
              child: ValueBuilder<bool?>(
                  initialValue: controller.adDetails!.furnished == 1,
                  onUpdate: (v) => controller.isFurnished = v!,
                  builder: (value, update) => CustomCheckboxListTile(
                        label: 'مؤثثة',
                        isSelected: value!,
                        onChanged: update,
                      ))),
          Expanded(
              child: ValueBuilder<bool?>(
                  initialValue: controller.adDetails!.kitchen == 1,
                  onUpdate: (v) => controller.isKitchenExist = v!,
                  builder: (value, update) => CustomCheckboxListTile(
                        label: 'مطبخ',
                        isSelected: value!,
                        onChanged: update,
                      ))),
        ],
      ),
      sizedBoxH5(),
      Row(
        children: [
          Expanded(
              child: ValueBuilder<bool?>(
                  initialValue: controller.adDetails!.appendix == 1,
                  onUpdate: (v) => controller.isAppendixExist = v!,
                  builder: (value, update) => CustomCheckboxListTile(
                        label: 'ملحق',
                        isSelected: value!,
                        onChanged: update,
                      ))),
          Expanded(
              child: ValueBuilder<bool?>(
                  initialValue: controller.adDetails!.innerStaircase == 1,
                  onUpdate: (v) => controller.isInnerStaircaseExist = v!,
                  builder: (value, update) => CustomCheckboxListTile(
                        label: 'درج داخلي',
                        isSelected: value!,
                        onChanged: update,
                      ))),
        ],
      ),
    ];
  }

  Widget _propertyTypeSection() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ValueBuilder<int?>(
        initialValue: _homeController.types
            .firstWhereOrNull((e) => e.name == controller.adDetails!.type)
            ?.id,
        onUpdate: (v) => controller.propertyType = v!,
        builder: (value, update) => DropdownButton<int>(
            isExpanded: true,
            hint: Text('نوع العقار'),
            items: _homeController.types.sublist(1).map((Category category) {
              return DropdownMenuItem<int>(
                value: category.id,
                child: Text(category.name),
              );
            }).toList(),
            value: value,
            onChanged: update),
      ),
    );
  }

  Widget _buildNewImageSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: SizedBox(
        height: 100,
        child: Obx(() => ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.images.length,
            itemBuilder: (_, index) => Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: () =>
                        controller.removeNewImage(controller.images[index]),
                    child: Image.file(
                      File(controller.images[index]),
                      height: 100,
                      width: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                ))),
      ),
    );
  }

  Widget _buildPriceSection() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  color: Colors.grey,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    Text('السوم'),
                    sizedBoxw5(),
                    Expanded(
                      child: SizedBox(
                        height: 40,
                        child: TextField(
                          controller: controller.priceReductionController,
                          keyboardType: TextInputType.number,
                          onChanged: (v) {
                            if (controller.priceController.text.isNotEmpty)
                              controller.priceController.clear();
                            if (controller.isPriceEnable) {
                              controller.setIsPriceEnable(false);
                            }
                          },
                          decoration: InputDecoration(
                            hintText: 'السوم',
                            hintStyle: TextStyle(
                              fontSize: 15,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    Obx(
                      () => Checkbox(
                          value: !controller.isPriceEnable,
                          onChanged: (val) {
                            if (val != null && val) {
                              if (controller.isPriceEnable) {
                                controller.priceController.clear();
                                controller.setIsPriceEnable(false);
                              }
                            }
                          }),
                    )
                  ],
                ),
              ),
            ),
          ),
          sizedBoxw5(),
          Expanded(
              child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(
                color: Colors.grey,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  Text('سعر ثابت'),
                  sizedBoxw5(),
                  Expanded(
                    child: SizedBox(
                      height: 40,
                      child: TextField(
                        keyboardType: TextInputType.number,
                        controller: controller.priceController,
                        onChanged: (v) {
                          if (controller
                              .priceReductionController.text.isNotEmpty)
                            controller.priceReductionController.clear();
                          if (!controller.isPriceEnable) {
                            controller.setIsPriceEnable(true);
                          }
                        },
                        decoration: InputDecoration(
                          hintText: '',
                          filled: true,
                          fillColor: Colors.white,
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  Obx(() => Checkbox(
                      value: controller.isPriceEnable,
                      onChanged: (val) {
                        if (val != null && val) {
                          if (!controller.isPriceEnable) {
                            controller.priceReductionController.clear();
                            controller.setIsPriceEnable(true);
                          }
                        }
                      })),
                ],
              ),
            ),
          ))
        ],
      ),
    );
  }

  Widget CustomCheckboxListTile({
    required String label,
    required bool isSelected,
    required ValueChanged<bool> onChanged,
  }) {
    return CheckboxListTile(
      dense: true,
      title: Text(label),
      value: isSelected,
      onChanged: (v) => onChanged(v!),
      controlAffinity: ListTileControlAffinity.leading, //  <-- leading Checkbox
    );
  }

  void _openGallery({isFromCamera = false}) async {
    final images = await ImagePicker().pickMultiImage(imageQuality: 80);
    if (images != null) {
      controller.addNewImages(images.map((e) => e.path).toList());
    }
  }

  void _openCamera() async {
    final image = await ImagePicker()
        .pickImage(source: ImageSource.camera, imageQuality: 80);
    if (image != null) {
      controller.addNewImages([image.path]);
    }
  }
}
