import 'package:eaqarat/app/modules/items_list/controllers/items_list_controller.dart';
import 'package:eaqarat/app/modules/items_list/views/component/offer_filter.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:eaqarat/app/modules/items_list/views/component/offer_card.dart';
import 'package:intl/intl.dart';

class ItemsListView extends GetView<ItemsListController> {
  const ItemsListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Obx(
          () => Text(controller.title),
        ),
      ),
      body: Obx(
        () => controller.isLoading
            ? Center(child: CircularProgressIndicator(),)
            : controller.ads.isEmpty
                ? Center(
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          controller.isFavorite ?  'assets/image/FavoriteِEmpty.png' : 'assets/image/logoicons.jpg',
                          height: 300,
                          width: 300,
                        ),
                        Text(controller.isFavorite ? 'لا يوجد اعلانات مفضلة': 'لا يوجد اعلانات متاحة')
                      ],
                    ),
                )
                : Stack(
                    children: [
                      SingleChildScrollView(
                        child: Column(
                          children: [
                            SizedBox(
                              height: 10,
                            ),
                            if (!controller.isFavorite)
                              Obx(
                                () => offerFiltter(
                                    isByPrice: controller.isByPrice,
                                    toggle: controller.togglePrice),
                              ),
                            ...controller.ads.map(
                              (e) => OfferCard(
                                imageurl: e.images.isNotEmpty ? e.images.first : '',
                                isFavorite: e.isFavourite,
                                onFavoriteClick: () =>
                                    controller.toggleFavorite(e),
                                realStausName: e.type,
                                realStaustime: e.time,
                                realStausPrice: NumberFormat.decimalPattern()
                                    .format(int.parse(e.price)),
                                realStausBadCount: e.room.toString(),
                                realStaustollatCount: e.bathroom.toString(),
                                realStausAddress: e.area.toString(),
                                isFeatured: controller.isFeatured,
                                onTap: () {
                                  Get.toNamed(Routes.PROPERTY_VIEW,
                                      arguments: e.id);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      controller.isItemsLoading
                          ? Align(
                              alignment: Alignment.center,
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 100),
                                child: CircularProgressIndicator.adaptive(),
                              ),
                            )
                          : SizedBox()
                    ],
                  ),
      ),
    );
  }
}
