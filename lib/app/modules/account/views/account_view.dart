import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/app/modules/items_list/controllers/items_list_controller.dart';
import 'package:eaqarat/app/modules/orderList/views/component/order_card.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/data/model/account_ad_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:eaqarat/app/modules/account/controllers/account_controller.dart';
import 'package:intl/intl.dart';

class AccountView extends GetView<AccountController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomSheet: Obx(() => controller.account != null &&
              (controller.account!.isMarketerAccount ||
                  controller.isAccountOwner)
          ? BottomNavigationBar(
              showSelectedLabels: true,
              type: BottomNavigationBarType.fixed,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(Icons.favorite),
                  label: 'عملائي ',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.attachment),
                  label: 'المزادات ',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.chat),
                  label: 'خبراء العقار ',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.read_more),
                  label: 'المدونة  ',
                ),
              ],
              currentIndex: 0,
              selectedItemColor: Colors.amber[800],
              unselectedItemColor: Colors.grey,
              onTap: (index) {},
            )
          : SizedBox()),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: Obx(
              () => controller.account != null &&
                      controller.account!.isOwnerAccount
                  ? Text('مالك عقار')
                  : controller.account != null &&
                          controller.account!.isMarketerAccount
                      ? Text('مسوق')
                      : SizedBox(),
            ),
            snap: true,
            floating: true,
            elevation: 0,
            actions: [
              IconButton(
                  onPressed: () {
                    Get.toNamed(Routes.SETTING);
                  },
                  icon: Icon(Icons.settings)),
              if (controller.isLoggedIn)
                IconButton(
                    onPressed: () {
                      Get.toNamed(Routes.MAIN_CHAT);
                    },
                    icon: Icon(Icons.chat_bubble_outline)),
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
            flexibleSpace:
                Obx(() => controller.account != null ? userinfo() : SizedBox()),
          ),
          Obx(
            () => controller.isLoading || controller.account == null
                ? SliverFillRemaining(
                    child: Column(
                      children: [
                        controller.isLoading
                            ? SizedBox(
                                width: 35,
                                height: 35,
                                child: CircularProgressIndicator.adaptive())
                            : controller.isLoggedIn
                                ? TextButton(
                                    onPressed: controller.getAccount,
                                    child: Text(
                                        'فشل جلب البيانات اضغط لاعادة المحاولة'))
                                : TextButton(
                                    onPressed: () => Get.toNamed(Routes.LOGIN),
                                    child: Text('يرجي تسجيل الدخول'))
                      ],
                    ),
                  )
                : SliverList(
                    delegate: SliverChildListDelegate([
                      if (controller.isAccountOwner)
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
                                  child: Text('اعلانات العضو'),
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
                                                  if (controller.isLoggedIn) {
                                                    Get.toNamed(
                                                        Routes.PROPERTY_ADD);
                                                  } else {
                                                    _showMustLoginDialog();
                                                  }
                                                },
                                                child: Text('اضافة إعلان جديد'),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 250,
                                              child: ElevatedButton(
                                                onPressed: () {
                                                  if (controller.isLoggedIn) {
                                                    Get.toNamed(
                                                        Routes.PROPERTY_ADD);
                                                  } else {
                                                    _showMustLoginDialog();
                                                  }
                                                },
                                                child: Text(
                                                    'اضافة إعلان جديد بمساعدة مسوق'),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 250,
                                              child: ElevatedButton(
                                                onPressed: () {
                                                  if (controller.isLoggedIn) {
                                                    Get.toNamed(
                                                        Routes.PROPERTY_ADD);
                                                  } else {
                                                    _showMustLoginDialog();
                                                  }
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

  Widget _buildNormalAds() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 50),
      child: Column(
        children:
            controller.account!.ads.map((e) => _buildAd(e, false)).toList(),
      ),
    );
  }

  Widget _buildFeaturedAds() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 50),
      child: Column(
        children:
            controller.account!.ads.map((e) => _buildAd(e, true)).toList(),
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
                image: NetworkImage(controller.account!.img),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(
            height: 15,
          ),
          Text(
            controller.account?.name ?? '',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
          SizedBox(
            height: 5,
          ),
          Text(
            'المتابعون ${controller.account?.followers}',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w200,
            ),
          ),
          SizedBox(
            height: 5,
          ),
          Text(
            controller.account?.joinDate ?? '',
            style: TextStyle(fontSize: 10),
          ),
          SizedBox(
            height: 5,
          ),
          if (controller.account!.isOwnerAccount ||
              controller.account!.isMarketerAccount)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'تم التحقق من الحساب',
                style:
                    TextStyle(color: Colors.blue, fontWeight: FontWeight.w600),
              ),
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
                  if (controller.account!.isOwnerAccount ||
                      controller.account!.isMarketerAccount)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('اسم الشركة :'),
                        Text(
                          controller.account?.facilityName ?? '',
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
                        controller.account?.realEstateAdvertiserNumber ?? '',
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
                              Text(NumberFormat.decimalPattern()
                                  .format(ad.price)),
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

  Widget _buildMyRequests() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 50),
      child: Column(
        children: controller.orders
            .map((e) => orderCard(
                title: e.name,
                subtitle: e.phone,
                onDeleteClick: () => _showDeleteRequestConfirmDialog(e.id!)))
            .toList(),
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
        onConfirm: () {
          Get.back();
          controller.deleteAd(id);
        });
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

  void _showMustLoginDialog() {
    Get.defaultDialog(
        title: 'تسجيل دخول مطلوب',
        middleText: 'يجب تسجيل الدخول أولا لاضافة محتوى جديد',
        textConfirm: 'حسنا',
        textCancel: 'لاحقا',
        onConfirm: () => Get.toNamed(Routes.LOGIN),
        confirmTextColor: Colors.white);
  }
}
