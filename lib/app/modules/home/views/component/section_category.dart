import 'package:eaqarat/app/modules/items_list/controllers/items_list_controller.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

SectionCategoryList({
  required List<String> widgetList,
  required List<Color> colorList,
  required ValueChanged<int> onTap,
}) {
  var selectIndex = 0.obs;

  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Obx(() {
      return Container(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: List.generate(
              widgetList.length,
              (index) {
                return InkWell(
                  onTap: () {
                    selectIndex.value = index;
                    Get.toNamed(Routes.ITEMS_LIST,
                        arguments: ItemsListType.normal);
                    onTap(index);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Container(
                      width: 80,
                      decoration: BoxDecoration(
                        color: selectIndex.value == index
                            ? Colors.blue
                            : Colors.transparent,
                        border: Border.all(
                          color: colorList.elementAt(index),
                        ),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(widgetList.elementAt(index)),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      );
    }),
  );
}
