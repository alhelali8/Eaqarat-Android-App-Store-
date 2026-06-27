import 'package:eaqarat/app/modules/home/controllers/home_controller.dart';
import 'package:eaqarat/app/modules/home/views/component/area_avg_price_widget.dart';
import 'package:eaqarat/app/modules/home/views/component/area_review_widget.dart';
import 'package:eaqarat/app/modules/home/views/component/area_search_delegate.dart';
import 'package:eaqarat/app/modules/home/views/rate_area_view.dart';
import 'package:eaqarat/app/modules/items_list/controllers/items_list_controller.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:super_tooltip/super_tooltip.dart';
import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/domain/entity/map_ad_item.dart';
import 'package:eaqarat/app/modules/home/views/component/map_view_count.dart';
import 'package:eaqarat/app/modules/home/views/component/real_Status_map_card.dart';
import 'package:eaqarat/app/modules/home/views/component/section_news.dart';
import 'component/map_bnt.dart';
import 'component/section_serech.dart';

class MapView extends StatelessWidget {
  final HomeController controller;

  MapView(
    this.controller, {
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade400,
      body: Obx(
        () => controller.isLoading
            ? Center(
                child: Center(
                  child: CircularProgressIndicator.adaptive(),
                ),
              )
            : !controller.isLoading && controller.types.isEmpty
                ? Center(
                    child: Center(
                      child: TextButton(
                        child: Text('فشل جلب البيانات اضغط للاعادة'),
                        onPressed: controller.loadData,
                      ),
                    ),
                  )
                : Stack(
                    children: [
                      GoogleMap(
                        initialCameraPosition: controller.cameraPosition ??
                            CameraPosition(target: LatLng(0, 0)),
                        onMapCreated: (v) => controller.googleMapController = v,
                        markers: controller.mapAds == null
                            ? Set()
                            : controller.mapAds!.items
                                .map((e) => _buildMarker(context, e))
                                .toSet(),
                      ),
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 25),
                            child: Obx(
                              () => SizedBox(
                                height: 40,
                                width: Get.width,
                                child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: controller.types.length,
                                    itemBuilder: (_, index) {
                                      return GestureDetector(
                                        onTap: () =>
                                            controller.changeCurrentType(index),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 5,
                                          ),
                                          child: Obx(
                                            () => Chip(
                                              label: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 5),
                                                child: Text(
                                                  controller.types[index].name,
                                                  style: TextStyle(
                                                      color: controller
                                                                  .currentType ==
                                                              index
                                                          ? Colors.white
                                                          : null),
                                                ),
                                              ),
                                              backgroundColor:
                                                  controller.currentType ==
                                                          index
                                                      ? Colors.blue
                                                      : Colors.white12,
                                            ),
                                          ),
                                        ),
                                      );
                                    }),
                              ),
                            ),
                          ),
                          SectionSerech(
                              onAreaClick: () async {
                                final area = await showSearch(
                                    context: context,
                                    delegate:
                                        AreaSearchDelegate(controller.areas));
                                if (area != null)
                                  controller.changeCurrentArea(area);
                              },
                              onRatingClick: _onRatingAreaClick,
                              onSearchClick: () => Get.toNamed(Routes.SEARCH),
                              currentArea: controller.currentArea?.name ?? ''),
                          SectionNews(
                            newsList: controller.mapAds?.news ?? [],
                          ),
                          MapViewCount(
                            count: controller.mapAds?.countView ?? 0,
                          ),
                          Expanded(child: Container()),
                          //TODO BUTTON HOME anwer
                          ButtonGroup(
                            mazzadClick: () => Get.toNamed(controller.userData == null ? Routes.LOGIN : Routes.auction),
                            rahanClick: () => Get.toNamed(Routes.ITEMS_LIST, arguments: ItemsListType.bank),
                            offerClick: () => Get.toNamed(Routes.ITEMS_LIST, arguments: ItemsListType.featured),
                            orderClick: () => Get.toNamed(Routes.ORDER_LIST),
                          ),
                          sizedBoxH10(),
                        ],
                      ),
                      Obx(() => controller.isMapLoading
                          ? Align(
                              alignment: Alignment.center,
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 100),
                                child: CircularProgressIndicator.adaptive(),
                              ),
                            )
                          : SizedBox())
                    ],
                  ),
      ),
    );
  }

  void _onRatingAreaClick() async {
    await controller.getCurrentAreaDetails();

    if (controller.currentAreaDetails != null) {
      Get.dialog(AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          content: SizedBox(
            height: Get.height * .8,
            width: Get.width,
            child: SingleChildScrollView(
              child: Obx(
                () => Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GestureDetector(
                          onTap: () => controller.changeIsRatingAreaShow(true),
                          child: Chip(
                            label: Text(
                              'تقييم حي ${controller.currentArea!.name}',
                              style: TextStyle(
                                  color: controller.isRatingAreaShow
                                      ? Colors.white
                                      : null),
                            ),
                            backgroundColor: controller.isRatingAreaShow
                                ? Colors.blue
                                : null,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => controller.changeIsRatingAreaShow(false),
                          child: Chip(
                            label: Text('متوسط الاسعار',
                                style: TextStyle(
                                    color: !controller.isRatingAreaShow
                                        ? Colors.white
                                        : null)),
                            backgroundColor: !controller.isRatingAreaShow
                                ? Colors.blue
                                : null,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    if (controller.isRatingAreaShow)
                      AreaReviewWidget(
                        controller.currentAreaDetails!,
                        OnRateClick: controller.userData != null
                            ? () {
                                controller.ratingComment = null;
                                controller.areaRating = null;
                                controller.servicesRating = null;
                                Get.to(RateAraView());
                              }
                            : null,
                      )
                    else
                      AreaAvgPriceWidget(controller.currentAreaDetails!)
                  ],
                ),
              ),
            ),
          )));
    }
  }

  Marker _buildMarker(BuildContext context, MapAdItem mapAdItem) {
    return Marker(
        onTap: () async {
          await controller.getMapAdBrief(mapAdItem.id);
          if (controller.currentMapAdBrief != null) {
            SuperTooltip? tooltip;
            tooltip = SuperTooltip(
              popupDirection: TooltipDirection.down,
              maxWidth: Get.width * .99,
              minimumOutSidePadding: 0,
              content: Material(
                child: Container(
                  child: realStatusMapCard(
                    imageurl: mapAdItem.images.isNotEmpty
                        ? mapAdItem.images.first
                        : '',
                    realStausName: mapAdItem.type,
                    realStausPrice: NumberFormat.decimalPattern()
                        .format(int.tryParse(mapAdItem.price) ?? 0),
                    realStausAddress: controller.currentMapAdBrief!.area,
                    realStaustollatCount:
                        controller.currentMapAdBrief!.bathroom,
                    realStausBadCount: controller.currentMapAdBrief!.hall,
                    realStausRoomsCount: controller.currentMapAdBrief!.room,
                    realStaustime: controller.currentMapAdBrief!.time,
                    onTap: () {
                      if (tooltip != null && tooltip.isOpen) {
                        tooltip.close();
                      }

                      Get.toNamed(Routes.PROPERTY_VIEW,
                          arguments: mapAdItem.id);
                    },
                  ),
                ),
              ),
            );

            tooltip.show(context);
          }
        },
        position: LatLng(mapAdItem.lat, mapAdItem.long),
        markerId: MarkerId(mapAdItem.id.toString()),
        icon: BitmapDescriptor.fromBytes(mapAdItem.markerData));
  }
}
