import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/app/modules/home/controllers/home_controller.dart';
import 'package:eaqarat/app/modules/items_list/controllers/items_list_controller.dart';
import 'package:eaqarat/app/modules/marketer_profile/controllers/marketer_profile_controller.dart';
import 'package:eaqarat/app/modules/orderList/views/component/order_card.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/data/model/account_ad_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../items_list/controllers/items_list_controller.dart';

class MarketerProfileView extends GetView<MarketerProfileController> {
  MarketerProfileView({Key? key});

  final _homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            snap: true,
            floating: true,
            elevation: 0,
            actions: [
              if (!controller.isAccountOwner && controller.userData != null)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Obx(
                    () {
                      final marketer = _homeController.marketers
                          .firstWhere((e) => e.id == controller.marketerId);

                      final isFollow = _homeController.followersMarketers
                              .firstWhereOrNull((e) => e.id == marketer.id) !=
                          null;
                      return ElevatedButton(
                        onPressed: () {
                          if (isFollow) {
                            _homeController
                                .unFollowMarketer(controller.marketerId);
                          } else {
                            _homeController.followMarketer(marketer);
                          }
                        },
                        child: Text(_homeController.followersMarketers
                                    .firstWhereOrNull(
                                        (e) => e.id == controller.marketerId) !=
                                null
                            ? 'الغاء المتابعة'
                            : 'تابع'),
                      );
                    },
                  ),
                ),
              if (controller.isAccountOwner)
                IconButton(
                    onPressed: () {
                      Get.toNamed(Routes.SETTING);
                    },
                    icon: Icon(Icons.settings)),
              if (controller.isAccountOwner)
                IconButton(
                    onPressed: () {
                      Get.toNamed(Routes.MAIN_CHAT);
                    },
                    icon: Icon(Icons.chat_bubble_outline)),
              if (controller.isAccountOwner)
                IconButton(
                    onPressed: () {
                      Get.toNamed(Routes.NOTIFACTION);
                    },
                    icon: Icon(Icons.notifications_none)),
              IconButton(
                  onPressed: () => Get.toNamed(Routes.ITEMS_LIST,
                      arguments: ItemsListType.favorite),
                  icon: Icon(
                    Icons.favorite,
                    color: Colors.orange,
                  )),
            ],
            collapsedHeight: 420,
            flexibleSpace: Obx(() =>
                controller.marketerProfile != null ? userinfo() : SizedBox()),
          ),
          Obx(
            () => controller.isLoading || controller.marketerProfile == null
                ? SliverFillRemaining(
                    child: Column(
                      children: [
                        controller.isLoading
                            ? SizedBox(
                                width: 35,
                                height: 35,
                                child: CircularProgressIndicator.adaptive())
                            : TextButton(
                                onPressed: controller.getMarketerProfile,
                                child: Text(
                                    'فشل جلب البيانات اضغط لاعادة المحاولة'),
                              )
                      ],
                    ),
                  )
                : SliverList(
                    delegate: SliverChildListDelegate([
                      SizedBox(
                        height: 20,
                      ),
                      if (controller.isAccountOwner)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () => Get.toNamed(Routes.appContract),
                              child: Column(
                                children: [
                                  Container(
                                    color: Colors.grey[200],
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Icon(
                                        Icons.fingerprint,
                                        size: 30,
                                      ),
                                    ),
                                  ),
                                  Text('عقدي مع التطبيق')
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 30,
                            ),
                            GestureDetector(
                              onTap: () => Get.toNamed(Routes.ownersContracts),
                              child: Column(
                                children: [
                                  Container(
                                    color: Colors.grey[200],
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Icon(
                                        Icons.done,
                                        size: 30,
                                      ),
                                    ),
                                  ),
                                  Text('العقود الموقعة مع الملاك')
                                ],
                              ),
                            ),
                          ],
                        ),
                      SizedBox(
                        width: Get.width,
                        height: 80,
                        child: DefaultTabController(
                          length: 4,
                          child: PreferredSize(
                            preferredSize: Size.fromHeight(60.0),
                            child: TabBar(
                              indicatorColor: Colors.black,
                              labelColor: Colors.black,
                              unselectedLabelColor: Colors.black,
                              onTap: controller.changeCurrentTab,
                              tabs: [
                                Tab(
                                  //  icon: Icon(Icons.directions_bike),
                                  child: Text('اعلانات المسوق'),
                                ),
                                Tab(
                                  // icon: Icon(Icons.directions_transit),
                                  child: Text('الاعلانات المميزة'),
                                ),
                                Tab(
                                  // icon: Icon(Icons.directions_car),
                                  child: Text('اضافة الاعلانات'),
                                ),
                                Tab(
                                  // icon: Icon(Icons.directions_car),
                                  child: Text('طلباتي'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Obx(
                        () => controller.currentTab == 0
                            ? _buildNormalAds()
                            : controller.currentTab == 1
                                ? _buildFeaturedAds()
                                : controller.currentTab == 2
                                    ? Padding(
                                        padding: const EdgeInsets.all(15),
                                        child: Column(
                                          children: [
                                            SizedBox(
                                              width: 250,
                                              child: ElevatedButton(
                                                onPressed: () {
                                                  Get.toNamed(
                                                      Routes.PROPERTY_ADD);
                                                },
                                                child: Text('اضافة إعلان جديد'),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 250,
                                              child: ElevatedButton(
                                                onPressed: () {
                                                  Get.toNamed(
                                                      Routes.PROPERTY_ADD);
                                                },
                                                child: Text(
                                                    'اضافة إعلان جديد بمساعدة مسوق'),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 250,
                                              child: ElevatedButton(
                                                onPressed: () {
                                                  Get.toNamed(
                                                      Routes.PROPERTY_ADD);
                                                },
                                                child: Text(
                                                    'اضافة إعلان جديد بمساعدة الادارة'),
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    : _buildMyRequests(),
                      )
                    ]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildMyRequests() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 50),
      child: Column(
        children: controller.orders
            .map((e) => orderCard(
                title: e.name,
                subtitle: e.phone,
                onDeleteClick: () => controller.isAccountOwner
                    ? _showDeleteRequestConfirmDialog(e.id!)
                    : null))
            .toList(),
      ),
    );
  }

  Widget userinfo() {
    return Padding(
      padding: const EdgeInsets.only(top: 100),
      child: Column(
        children: [
          Container(
            width: 82,
            height: 82,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: NetworkImage(controller.marketerProfile!.img),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(
            height: 15,
          ),
          Text(
            controller.marketerProfile?.name ?? '',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
          SizedBox(
            height: 5,
          ),
          Text(
            'المتابعون ${controller.marketerProfile?.followers}',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w200,
            ),
          ),
          SizedBox(
            height: 5,
          ),
          Text(
            controller.marketerProfile?.joinDate ?? '',
            style: TextStyle(fontSize: 10),
          ),
          SizedBox(
            height: 5,
          ),
          Container(
            height: 100,
            width: Get.width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.grey[200],
              border: Border.all(
                color: Colors.grey.withOpacity(.3),
                width: 1,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('اسم الشركة :'),
                      Text(
                        controller.marketerProfile?.facilityName ?? '',
                        maxLines: 1,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('رقم المعلن العقاري :'),
                      Text(
                        controller
                                .marketerProfile?.realEstateAdvertiserNumber ??
                            '',
                        maxLines: 1,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildNormalAds() {
    return Column(
      children: controller.marketerProfile!.ads
          .map((e) => _buildAd(e, false))
          .toList(),
    );
  }

  Widget _buildFeaturedAds() {
    return Column(
      children: controller.marketerProfile!.ads
          .map((e) => _buildAd(e, true))
          .toList(),
    );
  }

  Widget _buildAd(AccountAdModel ad, bool isFeaturedAd) {
    return Container(
      height: 200,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Card(
          child: InkWell(
            onTap: () {
              Get.toNamed(Routes.PROPERTY_VIEW, arguments: ad.id);
            },
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(ad.type),
                          Row(
                            children: [
                              Text(
                                NumberFormat.decimalPattern().format(ad.price),
                              ),
                              sizedBoxw5(),
                              Text('ريال '),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                'حالة الاعلان ',
                                style: TextStyle(
                                    color: Color.fromARGB(255, 14, 11, 11)),
                              ),
                              sizedBoxw5(),
                              isFeaturedAd
                                  ? Text(
                                      'اعلان مميز',
                                      style:
                                          TextStyle(color: Color(0xffFDBC4B)),
                                    )
                                  : ad.status == 2
                                      ? Text(
                                          'اعلان منتهي',
                                          style: TextStyle(color: Colors.red),
                                        )
                                      : Text(
                                          'اعلان عادي',
                                        ),
                            ],
                          ),
                          if (controller.isAccountOwner)
                            Row(
                              children: [
                                TextButton.icon(
                                  onPressed: () => Get.toNamed(
                                      Routes.PROPERTY_EDIT,
                                      arguments: ad.id),
                                  label: Text('تعديل'),
                                  icon: Icon(Icons.add),
                                ),
                                TextButton.icon(
                                  onPressed: () =>
                                      _showDeleteAdConfirmDialog(ad.id),
                                  label: Text('حذف'),
                                  icon: Icon(Icons.delete),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.network(
                        ad.img,
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
                if (controller.isAccountOwner)
                  ad.status == 2
                      ? SizedBox(
                          width: MediaQuery.of(Get.context!).size.width,
                          child: ElevatedButton(
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.all(
                                  Get.theme.primaryColor),
                            ),
                            onPressed: () => controller.reShareAd(ad.id),
                            child: Text('اعادة نشر الاعلان'),
                          ),
                        )
                      : !isFeaturedAd
                          ? SizedBox(
                              width: MediaQuery.of(Get.context!).size.width,
                              child: ElevatedButton(
                                style: ButtonStyle(
                                  backgroundColor: MaterialStateProperty.all(
                                      Color(0xffCE9528)),
                                ),
                                onPressed: () {
                                  Get.toNamed(Routes.ADS_UNIQUE);
                                },
                                child: Text('تمييز الاعلان'),
                              ),
                            )
                          : SizedBox(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showDeleteAdConfirmDialog(int id) {
    Get.defaultDialog(
        title: 'تأكيد',
        middleText: 'هل أنت متأكد من أنك تريد حذف هذا الاعلان',
        textConfirm: 'نعم',
        textCancel: 'لا',
        confirmTextColor: Colors.white,
        onCancel: Get.back,
        onConfirm: () => controller.deleteAd(id));
  }

  void _showDeleteRequestConfirmDialog(int id) {
    Get.defaultDialog(
        title: 'تأكيد',
        middleText: 'هل أنت متأكد من أنك تريد حذف هذا الطلب',
        textConfirm: 'نعم',
        textCancel: 'لا',
        confirmTextColor: Colors.white,
        onConfirm: () {
          Get.back();
          controller.deleteOrder(id);
        });
  }
}
