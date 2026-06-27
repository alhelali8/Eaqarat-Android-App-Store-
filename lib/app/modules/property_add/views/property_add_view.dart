import 'dart:io';
import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/app/modules/home/controllers/home_controller.dart';
import 'package:eaqarat/app/modules/home/views/component/area_search_delegate.dart';
import 'package:eaqarat/app/modules/property_add/views/component/pick_location.dart';
import 'package:eaqarat/domain/entity/category.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:eaqarat/app/modules/property_add/controllers/property_add_controller.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:eaqarat/app/modules/home/views/component/marketers_card.dart';

const coverageTypes = [
  'stc5G ',
  'stc4G ',
  'stc3G ',
];
const siteTypes = [
  'جنوب ',
  'شرق ',
  'غرب ',
  'شمال ',
  'وسط ',
];

class PropertyAddView extends GetView<ServiceAddController> {
  final _homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('بيانات الاعلان الجديد'),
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
              SectionInput2(),
              Divider(
                color: Colors.blue,
              ),
              ..._buildOptionsSection(),
              Divider(
                color: Colors.blue,
              ),
              SectionInput4(),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor:
                              MaterialStateProperty.all(Color(0xffE8A930)),
                          padding:
                              MaterialStateProperty.all(EdgeInsets.all(15)),
                        ),
                        onPressed: () {
                          // _showPaidBottomSheet(context);
                        },
                        child: Text('اعلان مميز'),
                      ),
                    ),
                    sizedBoxH10(),
                    SizedBox(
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
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void _showPaidBottomSheet(BuildContext context) {
    Get.bottomSheet(
      Container(
        height: Get.height * 0.7,
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.005,
                ),
                Image.asset(
                  'assets/image/image_big.png',
                  width: 50,
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.005,
                ),
                Text(
                  'اضافة اعلان مميذ',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.005,
                ),
                Text(
                    'هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى'),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.005,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    3,
                    (index) => Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        width: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Color(0xffE8A930),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey,
                              blurRadius: 5,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/image/image_big.png',
                                width: 20,
                              ),
                              Text(
                                'شهر',
                                style: TextStyle(color: Colors.red),
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    '100',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text('ريال'),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.005,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('اختر طريقة الدفع'),
                    sizedBoxH5(),
                    Row(
                      children: List.generate(
                        3,
                        (index) => Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey,
                                  blurRadius: 5,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            width: 100,
                            child: Image.asset(
                              'assets/image/image01.png',
                              width: 50,
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.005,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor:
                          MaterialStateProperty.all(Color(0xffE8A930)),
                      padding: MaterialStateProperty.all(EdgeInsets.all(15)),
                    ),
                    onPressed: () {},
                    child: Text('دفع التكلفة'),
                  ),
                )
              ],
            ),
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
      ValueBuilder<bool?>(
        initialValue: true,
        onUpdate: (v) => controller.isAcceptBank = v!,
        builder: (value, update) => SwitchListTile(
          value: value!,
          onChanged: update,
          title: Text('يقبل البنك'),
        ),
      ),
      sizedBoxH10(),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: ValueBuilder<int?>(
          initialValue: null,
          onUpdate: (v) => controller.propertyType = v,
          builder: (value, update) => DropdownButton<int>(
            isExpanded: true,
            hint: Text('نوع العقار'),
            value: value,
            items: _homeController.types.sublist(1).map((Category type) {
              return DropdownMenuItem<int>(
                value: type.id,
                child: Text(type.name),
              );
            }).toList(),
            onChanged: update,
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        child: ValueBuilder<int?>(
          initialValue: null,
          onUpdate: (v) => controller.area = v,
          builder: (value, update) => Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                  onPressed: () async {
                    final result = await showSearch(
                        context: context,
                        delegate: AreaSearchDelegate(_homeController.areas));
                    if (result != null) {
                      update(result);
                    }
                  },
                  child: Text('المنطقة')),
              Text(value == null
                  ? ''
                  : _homeController.areas
                          .firstWhereOrNull((e) => e.id == value)
                          ?.name ??
                      '')
            ],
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

  SectionInput2() {
    return Column(
      children: [
        ValueBuilder<String?>(
          initialValue: coverageTypes.first,
          onUpdate: (v) => controller.site = v!,
          builder: (value, update) => SelectItem(
              title: 'التغطية',
              items: coverageTypes,
              onSelected: update,
              selectedItem: value!),
        ),
        ValueBuilder<String?>(
          initialValue: siteTypes.first,
          onUpdate: (v) => controller.site = v!,
          builder: (value, update) => SelectItem(
              title: 'الواجهة',
              items: siteTypes,
              onSelected: update,
              selectedItem: value!),
        ),
        ValueBuilder<String?>(
          initialValue: '0',
          onUpdate: (v) => controller.rooms = int.tryParse(v!) ?? 0,
          builder: (value, update) => Row(
            children: [
              SelectItem(
                title: 'الغرف',
                items: List.generate(5, (i) => i.toString()),
                selectedItem: value!,
                onSelected: update,
              ),
              SizedBox(
                height: 40,
                width: 50,
                child: TextField(
                  onChanged: update,
                  keyboardType: TextInputType.number,
                  maxLines: 1,
                  maxLength: 2,
                  showCursor: false,
                  decoration: InputDecoration(
                      counterText: '',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                      )),
                ),
              ),
            ],
          ),
        ),
        ValueBuilder<String?>(
          initialValue: '0',
          onUpdate: (v) => controller.halls = int.tryParse(v!) ?? 0,
          builder: (value, update) => Row(
            children: [
              SelectItem(
                title: 'الصالات',
                items: List.generate(5, (i) => i.toString()),
                selectedItem: value!,
                onSelected: update,
              ),
              SizedBox(
                height: 40,
                width: 50,
                child: TextField(
                  onChanged: update,
                  keyboardType: TextInputType.number,
                  maxLines: 1,
                  maxLength: 2,
                  showCursor: false,
                  decoration: InputDecoration(
                      counterText: '',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                      )),
                ),
              )
            ],
          ),
        ),
        ValueBuilder<String?>(
          initialValue: '0',
          onUpdate: (v) => controller.bathrooms = int.tryParse(v!) ?? 0,
          builder: (value, update) => Row(
            children: [
              SelectItem(
                title: 'المياه',
                items: List.generate(5, (i) => i.toString()),
                selectedItem: value!,
                onSelected: update,
              ),
              SizedBox(
                height: 40,
                width: 50,
                child: TextField(
                  onChanged: update,
                  keyboardType: TextInputType.number,
                  maxLines: 1,
                  maxLength: 2,
                  showCursor: false,
                  decoration: InputDecoration(
                      counterText: '',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                      )),
                ),
              )
            ],
          ),
        ),
      ],
    );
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
          onChange: (v) => controller.officeNumber = int.tryParse(v) ?? 0,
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
          ValueBuilder<bool?>(
            initialValue: true,
            onUpdate: (v) => controller.administration = v!,
            builder: (value, update) => CheckboxListTile(
              title: Text("تفويض الاداره بالعرض، أوافق "),
              value: value,
              dense: true,
              onChanged: update,
              controlAffinity:
                  ListTileControlAffinity.leading, //  <-- leading Checkbox
            ),
          ),
          ValueBuilder<bool?>(
            initialValue: false,
            builder: (value, update) => CheckboxListTile(
              title: Text(
                  "تفويض مسوق  ${controller.marketedId != null ? _homeController.marketers.firstWhereOrNull((e) => e.id == controller.marketedId)?.name ?? '' : ''}"),
              value: value,
              dense: true,
              onChanged: (newValue) {
                if (newValue != null && newValue) {
                  Get.dialog(AlertDialog(
                    content: SizedBox(
                      height: Get.height * .8,
                      width: Get.width,
                      child: ListView.builder(
                        itemCount: _homeController.marketers.length,
                        itemBuilder: (_, index) => marketerCard(
                            image: _homeController.marketers[index].img,
                            name: _homeController.marketers[index].name,
                            onTap: () {
                              Get.back();
                              controller.marketedId =
                                  _homeController.marketers[index].id;
                              update(true);
                            }),
                      ),
                    ),
                  ));
                } else {
                  controller.marketedId = null;
                  update(newValue);
                }
              },
              controlAffinity:
                  ListTileControlAffinity.leading, //  <-- leading Checkbox
            ),
          )
        ],
      ),
    );
  }

  SectionInput4() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('معلومات العقار'),
        SizedBox(
          height: 10,
        ),
        defaultTextFormFiled(
            label: 'مساحة العقار المتر ',
            onChange: (v) => controller.size = int.tryParse(v) ?? 0),
        defaultTextFormFiled(
            label: 'عدد الشقق ',
            onChange: (v) => controller.apartmentCount = int.tryParse(v) ?? 0),
        defaultTextFormFiled(
            label: 'عمر العقار بالسنوات',
            onChange: (v) => controller.propertyAge = int.tryParse(v) ?? 0),
        defaultTextFormFiled(
            label: 'عرض الشارع بالمتر',
            onChange: (v) => controller.streetWidth = int.tryParse(v) ?? 0),
        defaultTextFormFiled(
          label: 'مساحة العقار كاملاً بالمتر',
          onChange: (v) => controller.allSize = int.tryParse(v) ?? 0,
        ),
      ],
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
    final currentArea = _homeController.areas.firstWhereOrNull(
        (e) => e.id == (controller.area ?? _homeController.userData!.areaId));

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
