import 'package:eaqarat/app/modules/items_list/views/component/offer_card.dart';
import 'package:eaqarat/app/modules/property_add/views/property_add_view.dart';
import 'package:eaqarat/app/modules/search/controllers/search_controller.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class SearchView extends GetView<SearchController> {
  const SearchView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        if (controller.result.isNotEmpty) {
          controller.clearResult();
          return Future.value(false);
        } else
          return Future.value(true);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('البحث'),
          centerTitle: true,
          elevation: 0,
        ),
        body: Obx(() => controller.isLoading
            ? Center(
                child: CircularProgressIndicator.adaptive(),
              )
            : controller.result.isNotEmpty
                ? ListView.builder(
                    itemCount: controller.result.length,
                    itemBuilder: (_, index) {
                      final e = controller.result[index];
                      return OfferCard(
                        imageurl: e.images.first,
                        isFavorite: e.isFavourite,
                        onFavoriteClick: () => controller.toggleFavorite(e),
                        realStausName: e.type,
                        realStaustime: e.time,
                        realStausPrice: NumberFormat.decimalPattern()
                            .format(int.parse(e.price)),
                        realStausBadCount: e.room.toString(),
                        realStaustollatCount: e.bathroom.toString(),
                        realStausAddress: e.area.toString(),
                        isFeatured: false,
                        onTap: () {
                          Get.toNamed(Routes.PROPERTY_VIEW, arguments: e.id);
                        },
                      );
                    },
                  )
                : SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Card(
                            color: Colors.grey[200],
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Obx(() => Row(
                                    children: [
                                      Text('البحث بالسعر'),
                                      Spacer(),
                                      GestureDetector(
                                        onTap: () =>
                                            controller.changeIsByLowPrice(true),
                                        child: Chip(
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                            backgroundColor:
                                                controller.isByLowPrice
                                                    ? Colors.blue
                                                    : null,
                                            label: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 40),
                                              child: Text('الادني',
                                                  style: TextStyle(
                                                      color: controller
                                                              .isByLowPrice
                                                          ? Colors.white
                                                          : null)),
                                            )),
                                      ),
                                      GestureDetector(
                                        onTap: () => controller
                                            .changeIsByLowPrice(false),
                                        child: Chip(
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                            backgroundColor:
                                                !controller.isByLowPrice
                                                    ? Colors.blue
                                                    : null,
                                            label: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 40),
                                              child: Text('الاعلي',
                                                  style: TextStyle(
                                                      color: !controller
                                                              .isByLowPrice
                                                          ? Colors.white
                                                          : null)),
                                            )),
                                      )
                                    ],
                                  )),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Card(
                            color: Colors.grey[200],
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Obx(() => Row(
                                    children: [
                                      Text('نوع العقار'),
                                      Spacer(),
                                      GestureDetector(
                                        onTap: () =>
                                            controller.changeIsAcceptBank(true),
                                        child: Chip(
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                            backgroundColor:
                                                controller.isAcceptBank
                                                    ? Colors.blue
                                                    : null,
                                            label: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 27),
                                              child: Text('يقبل البنك',
                                                  style: TextStyle(
                                                      color: controller
                                                              .isAcceptBank
                                                          ? Colors.white
                                                          : null)),
                                            )),
                                      ),
                                      GestureDetector(
                                        onTap: () => controller
                                            .changeIsAcceptBank(false),
                                        child: Chip(
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                            backgroundColor:
                                                !controller.isAcceptBank
                                                    ? Colors.blue
                                                    : null,
                                            label: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 27),
                                              child: Text('لا يقبل البنك',
                                                  style: TextStyle(
                                                      color: !controller
                                                              .isAcceptBank
                                                          ? Colors.white
                                                          : null)),
                                            )),
                                      )
                                    ],
                                  )),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 100,
                                    width: Get.width,
                                    child: defaultTextFormFiled(
                                        label: 'عمر العقار بالسنوات',
                                        onChange: (v) =>
                                            controller.propertyAge =
                                                int.tryParse(v) ?? 0),
                                  ),
                                  ValueBuilder<String?>(
                                    initialValue: 'الكل',
                                    onUpdate: (v) {
                                      if (v == 'الكل') {
                                        controller.site = null;
                                      } else {
                                        controller.site = v!;
                                      }
                                    },
                                    builder: (value, update) => SelectItem(
                                        title: 'الواجهة',
                                        items: List.from(siteTypes)
                                          ..insert(0, 'الكل'),
                                        onSelected: update,
                                        selectedItem: value!),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                children: [
                                  ValueBuilder<String?>(
                                    initialValue: 'الكل',
                                    onUpdate: (v) {
                                      if (v == 'الكل') {
                                        controller.rooms = null;
                                      } else {
                                        controller.rooms = int.tryParse(v!);
                                      }
                                    },
                                    builder: (value, update) => Row(
                                      children: [
                                        SelectItem(
                                          title: 'الغرف',
                                          items: List.generate(
                                              4, (i) => i.toString())
                                            ..insert(0, 'الكل'),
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
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                )),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  ValueBuilder<String?>(
                                    initialValue: 'الكل',
                                    onUpdate: (v) {
                                      if (v == 'الكل') {
                                        controller.halls = null;
                                      } else {
                                        controller.halls = int.tryParse(v!);
                                      }
                                    },
                                    builder: (value, update) => Row(
                                      children: [
                                        SelectItem(
                                          title: 'الصالات',
                                          items: List.generate(
                                              4, (i) => i.toString())
                                            ..insert(0, 'الكل'),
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
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                )),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  ValueBuilder<String?>(
                                    initialValue: 'الكل',
                                    onUpdate: (v) {
                                      if (v == 'الكل') {
                                        controller.halls = null;
                                      } else {
                                        controller.halls = int.tryParse(v!);
                                      }
                                    },
                                    builder: (value, update) => Row(
                                      children: [
                                        SelectItem(
                                          title: 'المياه',
                                          items: List.generate(
                                              4, (i) => i.toString())
                                            ..insert(0, 'الكل'),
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
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                )),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: MaterialButton(
                            color: Colors.blue,
                            minWidth: Get.width,
                            onPressed: controller.search,
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Text(
                                'بحث',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 16),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 50,
                        ),
                      ],
                    ),
                  )),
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
}
