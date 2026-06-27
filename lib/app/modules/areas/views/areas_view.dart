import 'package:eaqarat/app/modules/areas/controllers/areas_controller.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AreasView extends GetView<AreasController> {
  AreasView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        title: Text('المناطق'),
      ),
      body: Obx(
        () => controller.isLoading
            ? Center(
                child: CircularProgressIndicator.adaptive(),
              )
            : controller.areas.isEmpty
                ? Center(
                    child: TextButton(
                      child: Text('يبدو أنه لا يوجد بيانات , حاول مرة أخري'),
                      onPressed: controller.getAreas,
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: ListView.builder(
                      itemCount: controller.areas.length,
                      itemBuilder: (BuildContext context, int index) {
                        return GestureDetector(
                          onTap: () => Get.toNamed(Routes.areaAds,
                              arguments: controller.areas[index]),
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            color: Colors.grey[300],
                            margin: const EdgeInsets.all(8),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 20, horizontal: 10),
                              child: Text(controller.areas[index].name),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
      ),
    );
  }
}
