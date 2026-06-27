import 'package:eaqarat/app/modules/home/controllers/home_controller.dart';
import 'package:eaqarat/app/modules/home/views/component/marketers_card.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MarketersView extends StatelessWidget {
  final controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('المسوقين'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Obx(
        () => controller.isLoading
            ? Center(
                child: CircularProgressIndicator.adaptive(),
              )
            : controller.marketers.isEmpty
                ? Center(
                    child: TextButton(
                      child: Text('يبدو أنه لا يوجد بيانات , حاول مرة أخري'),
                      onPressed: controller.getMarketers,
                    ),
                  )
                : ListView.builder(
                    itemCount: controller.marketers.length,
                    itemBuilder: (_, index) {
                      final marketer = controller.marketers[index];

                      final isFollow = controller.followersMarketers
                              .firstWhereOrNull((e) => e.id == marketer.id) !=
                          null;

                      return marketerCard(
                        image: marketer.img,
                        name: marketer.name,
                        isFollow: isFollow,
                        onTap: () {
                          Get.toNamed(
                            Routes.marketerProfile,
                            arguments: marketer.id,
                          );
                        },
                        onFollowClick: () {
                          if (controller.userData == null) {
                            Get.toNamed(Routes.LOGIN);
                          } else {
                            if (isFollow) {
                              controller.unFollowMarketer(marketer.id);
                            } else {
                              controller.followMarketer(marketer);
                            }
                          }
                        },
                      );
                    },
                  ),
      ),
    );
  }
}
