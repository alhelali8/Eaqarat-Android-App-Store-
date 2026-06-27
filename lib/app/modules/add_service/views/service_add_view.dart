import 'dart:io';
import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/app/modules/home/controllers/home_controller.dart';
import 'package:eaqarat/app/modules/property_add/views/component/pick_location.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:eaqarat/app/modules/add_service/controllers/service_add_controller.dart';

class ServiceAddView extends GetView<ServiceAddController> {
  final _homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('اضافة اعلان خدمات عقارية'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...SectionInput1(context),
              Divider(
                color: Colors.blue,
              ),
              ..._buildOptionsSection(),
              Divider(
                color: Colors.blue,
              ),
              SectionInput5(),
              Divider(
                color: Colors.blue,
              ),
              SectionInput7(),
              Divider(
                color: Colors.blue,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Obx(
                        () => ElevatedButton(
                      style: ButtonStyle(
                        padding:
                        MaterialStateProperty.all(EdgeInsets.all(15)),
                      ),
                      onPressed:
                      controller.isLoading ? null : controller.sendAd,
                      child: Text('ارسال الاعلان'),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> SectionInput1(BuildContext context) {
    return [
      sizedBoxH10(),
      Padding(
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
                      sizedBoxw5(),
                      Text('السوم'),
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
                              hintText: '',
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
      ),
      sizedBoxH10(),
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        child: ValueBuilder<int?>(
          initialValue: null,
          onUpdate: (v) => controller.serviceId = v,
          builder: (value, update) => DropdownButton(
            isExpanded: true,
            hint: Text('نوع الخدمة'),
            value: value,
            items: _homeController.services
                .map((e) => DropdownMenuItem(child: Text(e.name), value: e.id))
                .toList(),
            onChanged: update,
          ),
        ),
      ),
      sizedBoxH10(),
      Row(
        children: [
          Obx(
            () => _buildCustomFlatBnt(
                title: 'موقع الخريطة',
                icon: Icons.location_on,
                color: controller.latLng != null ? Colors.green : null,
                onClick: _openLocationPicker),
          ),
          _buildCustomFlatBnt(
              title: 'اضافة صورة',
              icon: Icons.add_a_photo,
              onClick: _openCameraPicker),
          _buildCustomFlatBnt(
              title: 'اضافة صور',
              icon: Icons.photo_size_select_actual_outlined,
              onClick: _openGalleryPicker),
        ],
      ),
      SizedBox(
        width: Get.width,
        height: 100,
        child: Obx(() => ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.images.length,
              itemBuilder: (_, index) => GestureDetector(
                onTap: () => controller.removeImage(index),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.file(
                    File(
                      controller.images[index],
                    ),
                    height: 100,
                    width: 100,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            )),
      )
    ];
  }

  Widget _buildCustomFlatBnt({
    required String title,
    required IconData icon,
    VoidCallback? onClick,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: onClick,
        child: Container(
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: Colors.grey,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      sizedBoxH10(),
                      Icon(
                        icon,
                        color: color,
                      ),
                      sizedBoxH10(),
                      Text(title),
                      sizedBoxH10(),
                    ],
                  ),
                ),
              ),
            ],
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
                  initialValue: false,
                  onUpdate: (v) => controller.isCarEntranceExist = v!,
                  builder: (value, update) => CustomCheckboxListTile(
                        label: 'مدخل سيارة',
                        isSelected: value!,
                        onChanged: update,
                      ))),
          Expanded(
              child: ValueBuilder<bool?>(
                  initialValue: false,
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
                  initialValue: false,
                  onUpdate: (v) => controller.isMaidRoomExist = v!,
                  builder: (value, update) => CustomCheckboxListTile(
                        label: 'غرفة خادمة',
                        isSelected: value!,
                        onChanged: update,
                      ))),
          Expanded(
              child: ValueBuilder<bool?>(
                  initialValue: false,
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
                  initialValue: false,
                  onUpdate: (v) => controller.isFurnished = v!,
                  builder: (value, update) => CustomCheckboxListTile(
                        label: 'مؤثثة',
                        isSelected: value!,
                        onChanged: update,
                      ))),
          Expanded(
              child: ValueBuilder<bool?>(
                  initialValue: false,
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
                  initialValue: false,
                  onUpdate: (v) => controller.isAppendixExist = v!,
                  builder: (value, update) => CustomCheckboxListTile(
                        label: 'ملحق',
                        isSelected: value!,
                        onChanged: update,
                      ))),
          Expanded(
              child: ValueBuilder<bool?>(
                  initialValue: false,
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

  SectionInput5() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('معلومات المعلن'),
        SizedBox(
          height: 10,
        ),
        defaultTextFormFiled(
            label: 'اسم المكتب ',
            onChange: (v) => controller.officeName = v,
            keyboardType: TextInputType.text),
        defaultTextFormFiled(
          label: 'رقم المكتب ',
          onChange: (v) => controller.officeNumber = int.tryParse(v),
        ),
        defaultTextFormFiled(
          label: 'رقم التواصل ',
          onChange: (v) => controller.officeReach = v,
        ),
      ],
    );
  }

  SectionInput7() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('وصف العقار'),
          SizedBox(
            height: 10,
          ),
          TextField(
            maxLines: 5,
            onChanged: (v) => controller.desc = v,
            decoration: InputDecoration(
              hintText: 'وصف العقار',
              border: OutlineInputBorder(),
            ),
          ),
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

  void _openLocationPicker() async {
    final currentArea = _homeController.areas
        .firstWhereOrNull((e) => e.id == (_homeController.userData!.areaId));

    final result = await Get.to(
        PickLocation(latLng: LatLng(currentArea!.lat, currentArea.long)));

    if (result != null && result is LatLng) {
      controller.setLatLng(result);
    }
  }

  void _openCameraPicker() async {
    final image = await ImagePicker().pickImage(source: ImageSource.camera);
    if (image != null) {
      controller.addImages([image.path]);
    }
  }

  void _openGalleryPicker() async {
    final images = await ImagePicker().pickMultiImage();
    if (images != null) {
      controller.addImages(images.map((e) => e.path).toList());
    }
  }
}

myCheckboxListTile({
  required String label,
  VoidCallback? onChanged,
}) {
  var checkVal = false.obs;

  return Obx(() {
    return CheckboxListTile(
      dense: true,
      title: Text(label),
      value: checkVal.value,
      onChanged: (newValue) {
        checkVal.value = newValue!;
      },
      controlAffinity: ListTileControlAffinity.leading, //  <-- leading Checkbox
    );
  });
}

SelectItem({
  required title,
  required List<String> items,
  required ValueChanged<String> onSelected,
  required String selectedItem,
}) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 60,
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            sizedBoxw10(),
            Row(
              children: items
                  .map((e) => InkWell(
                        onTap: () => onSelected(e),
                        child: Padding(
                          padding: const EdgeInsets.all(0),
                          child: Container(
                            width: 50,
                            decoration: BoxDecoration(
                              color: e == selectedItem
                                  ? Colors.blue
                                  : Colors.transparent,
                              border: Border.all(
                                color: e == selectedItem
                                    ? Colors.blue
                                    : Colors.grey,
                              ),
                              borderRadius: BorderRadius.circular(0),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Center(
                                child: Container(
                                  width: 120,
                                  child: Text(
                                    e,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: e == selectedItem
                                          ? Colors.white
                                          : Colors.grey,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ))
                  .toList(),
            ),
          ],
        )
      ],
    ),
  );
}

defaultTextFormFiled({
  required String label,
  required ValueChanged<String> onChange,
  TextInputType keyboardType = TextInputType.number,
  int maxLines = 1,
}) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Row(
      children: [
        Container(
          width: 80,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(
          width: 10,
        ),
        Expanded(
          child: SizedBox(
            height: 60,
            child: TextField(
              onChanged: onChange,
              keyboardType: keyboardType,
              maxLines: maxLines,
              decoration: InputDecoration(
                hintText: label,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
