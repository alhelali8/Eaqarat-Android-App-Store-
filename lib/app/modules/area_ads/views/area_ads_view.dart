import 'package:eaqarat/app/modules/area_ads/controllers/areas_controller.dart';
import 'package:eaqarat/app/modules/home/controllers/home_controller.dart';
import 'package:eaqarat/app/modules/items_list/views/component/offer_card.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AreaAdsView extends GetView<AreaAdsController> {
  AreaAdsView({Key? key}) : super(key: key);

  final homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('اعلانات ${controller.area.name}'),
      ),
      body: Obx(
        () => controller.isLoading
            ? Center(
                child: CircularProgressIndicator.adaptive(),
              )
            : controller.ads.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/image/logoicons.jpg',
                          height: 300,
                          width: 300,
                        ),
                        Text('لا يوجد اعلانات متاحة')
                      ],
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: ListView.builder(
                      itemCount: controller.ads.length,
                      itemBuilder: (BuildContext context, int index) {
                        final e = controller.ads[index];
                        return OfferCard(
                          imageurl: e.images.isNotEmpty ? e.images.first : '',
                          isFavorite: e.isFavourite,
                          onFavoriteClick: () => controller.toggleFavorite(e),
                          realStausName: e.type,
                          realStaustime: e.time,
                          realStausPrice: NumberFormat.decimalPattern()
                              .format(int.parse(e.price)),
                          realStausBadCount: e.room.toString(),
                          realStaustollatCount: e.bathroom.toString(),
                          realStausAddress: e.area.toString(),
                          isFeatured: e.isFeatureAd,
                          onTap: () {
                            Get.toNamed(Routes.PROPERTY_VIEW, arguments: e.id);
                          },
                        );
                      },
                    ),
                  ),
      ),
    );
  }
}
