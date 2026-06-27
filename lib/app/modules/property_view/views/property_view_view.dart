import 'package:cached_network_image/cached_network_image.dart';
import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/Helper/WidgetShareApp/WidgetShareApp.dart';
import 'package:eaqarat/Helper/share_text.dart';
import 'package:eaqarat/app/modules/home/controllers/home_controller.dart';
import 'package:eaqarat/app/modules/property_view/views/component/address.dart';
import 'package:eaqarat/app/modules/property_view/views/component/info.dart';
import 'package:eaqarat/app/modules/property_view/views/component/price.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/domain/entity/ad.dart';
import 'package:eaqarat/domain/entity/chat_user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:eaqarat/app/modules/property_view/controllers/property_view_controller.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:eaqarat/app/modules/home/views/component/real_Status_map_card.dart';

class PropertyViewView extends StatelessWidget {

  final controller =
      Get.put(PropertyViewController(), tag: (Get.arguments as int).toString());

  final homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('مشاهدة الاعلان'),
        centerTitle: true,
        elevation: 0,
      ),
      bottomNavigationBar: Obx(
        () => controller.adDetails == null
            ? SizedBox()
            : BottomNavigationBar(
                items: [
                  BottomNavigationBarItem(
                    icon: Icon(controller.isFavorite
                        ? Icons.favorite
                        : Icons.favorite_border_rounded),
                    label: controller.isFavorite
                        ? 'احذف من الفضلة'
                        : 'اضف الي المفضلة',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.chat),
                    label: 'الدردشة ',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.share),
                    label: 'شارك  ',
                  ),
                ],
                currentIndex: 0,
                selectedItemColor: Colors.amber[800],
                unselectedItemColor: Colors.grey,
                onTap: (index) {
                  if (index == 0) controller.toggleIsFavorite();
                  if (index == 2) {
                    shareText(
                        'برنامج عقارات', controller.adDetails?.type ?? '');
                  }
                  if (index == 1) {
                    if (homeController.userData == null) {
                      Get.defaultDialog(
                          title: 'تسجيل دخول مطلوب',
                          middleText: 'يجب تسجيل الدخول أولا لاضافة إعلان جديد',
                          textConfirm: 'حسنا',
                          textCancel: 'لاحقا',
                          onConfirm: () => Get.toNamed(Routes.LOGIN),
                          onCancel: () => Get.back(),
                          confirmTextColor: Colors.white);
                    } else if (controller.adDetails != null &&
                        homeController.userData?.id !=
                            controller.adDetails?.userId) {
                      Get.toNamed(Routes.MAIN_CHAT);
                      Get.toNamed(Routes.CHAT,
                          arguments: ChatUser(
                              id: controller.adDetails!.id,
                              name: controller.adDetails!.userName,
                              image: controller.adDetails!.userImg));
                    }
                  }
                },
              ),
      ),
      body: Obx(
        () {
          final ad = controller.adDetails;
          return controller.isLoading
              ? Center(
                  child: CircularProgressIndicator.adaptive(),
                )
              : ad == null
                  ? Center(
                      child: TextButton(
                        child: Text(
                            'فشل تحميل بيانات الاعلان اضغط لاعادة المحاولة'),
                        onPressed: controller.getAdDetails,
                      ),
                    )
                  : SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            _buildSlider(),
                            sizedBoxH5(),
                            Row(
                              children: [
                                Spacer(),
                                _buildViewCount(),
                              ],
                            ),
                            sizedBoxH5(),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                controller.adDetails!.type,
                                style: TextStyle(fontSize: 25),
                              ),
                            ),
                            sizedBoxH5(),
                            Address(address: controller.adDetails!.area),
                            sizedBoxH10(),
                            Price(ad.price),
                            sizedBoxH5(),
                            ..._buildField(
                              ' يقبل البنك',
                              '${ad.bank == 0 ? 'لا' : 'نعم'}',
                            ),
                            ..._buildField(
                              ' يقبل المساومة',
                              '${ad.isFixedPrice == 1 ? 'لا' : 'نعم'}',
                            ),
                            ..._buildField(
                              'المنطقة',
                              '${ad.area}',
                            ),
                            ..._buildField(
                              'الموقع',
                              '${ad.adInterface}',
                            ),
                            ..._buildField(
                              'المساحة',
                              'متر ${ad.determineArea}',
                            ),
                            ..._buildField(
                              'مساحة البناء',
                              'غير متاح',
                            ),
                            ..._buildField(
                              'عدد الشقق',
                              '${ad.numberOfApartments}',
                            ),
                            ..._buildField(
                              'عمر البناء بالسنوات',
                              '${ad.propertyAge} سنوات',
                            ),
                            ..._buildField(
                              'الغرف',
                              '${ad.room}',
                            ),
                            ..._buildField(
                              'الصالات',
                              '${ad.hall}',
                            ),
                            ..._buildField(
                              'دورات المياه',
                              '${ad.bathroom}',
                            ),
                            ..._buildField(
                              'تغطية الشبكة',
                              '${ad.coverage}',
                            ),
                            ..._buildFieldInLogic(
                                'مدخل سيارة', ad.carEntrance != 0),
                            ..._buildFieldInLogic(
                                'غرفة سايق', ad.driverRoom != 0),
                            ..._buildFieldInLogic(
                                'غرفة خادمة', ad.maidRoom != 0),
                            ..._buildFieldInLogic('مسبح', ad.swimmingPool != 0),
                            ..._buildFieldInLogic('مؤثثة', ad.furnished != 0),
                            ..._buildFieldInLogic('ملحق', ad.appendix != 0),
                            ..._buildFieldInLogic('مطبخ', ad.kitchen != 0),
                            ..._buildFieldInLogic(
                                'درج داخلي', ad.innerStaircase != 0),
                            sizedBoxH15(),
                            _buildRating(),
                            sizedBoxH20(),
                            Text(
                              'وصف العقار', style: TextStyle(
                                fontSize: 15, fontWeight: FontWeight.bold),
                            ),
                            sizedBoxH10(),
                            Container(width: An.widthQuery(),child:An.text("${ad.des}",textAlign: TextAlign.center)),

                            sizedBoxH15(),
                            //=== خريطة الاعلان
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(0),
                                border: Border.all(color: Colors.blueGrey,)
                              ),
                              width: An.widthQuery(),
                              height: 300,
                              child: GoogleMap(
                                initialCameraPosition: CameraPosition(
                                    target: LatLng(ad.lat, ad.long), zoom: 13),
                                // TODO map zoom
                                markers: [
                                  Marker(
                                    markerId: MarkerId(ad.id.toString()),
                                    position: LatLng(ad.lat, ad.long),
                                  )
                                ].toSet(),
                              ),
                            ),
                            Divider(),
                            SizedBox(
                              height: 40,
                            ),
                            if (controller
                                .adDetails!.relatedAdsEntity.isNotEmpty)
                              Row(
                                children: [
                                  Text('عروض مشابهة',
                                      style: Get.textTheme.headline6),
                                ],
                              ),
                            sizedBoxH15(),
                            if (controller
                                .adDetails!.relatedAdsEntity.isNotEmpty)
                              SizedBox(
                                height: 200,
                                width: Get.width,
                                child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: controller
                                        .adDetails!.relatedAdsEntity.length,
                                    itemBuilder: (_, index) => _buildRelatedAd(
                                        controller.adDetails!
                                            .relatedAdsEntity[index])),
                              ),
                            Info(
                                name: ad.userName,
                                phoneNumber: ad.userPhone,
                                img: ad.userImg,
                                isVerifiedAccount: true,
                                ////////
                                whatsappNumber: ad.userPhone),
                            SizedBox(
                              height: 50,
                            ),
                          ],
                        ),
                      ),
                    );
        },
      ),
    );
  }

  Widget _buildViewCount() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.visibility, color: Colors.black54),
              SizedBox(
                width: 20,
              ),
              Text(
                controller.adDetails!.countView.toString(),
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w800),
              ),
              SizedBox(
                width: 20,
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSlider() {
    return Stack(
      fit: StackFit.loose,
      children: [
        SizedBox(
          width: Get.width,
          height: 300,
          child: controller.adDetails!.images.isEmpty
              ? Center(child: Text('لا يوجد صور'))
              : PageView(
                  controller: controller.pageController,
                  onPageChanged: controller.setCurrentSliderIndex,
                  children: controller.adDetails!.images.values
                      .map((value) => An.imageCached(
                            image: value,
                            width: Get.width,
                            radius: 10,
                            fit: BoxFit.fill,
                          ))
                      .toList(),
                ),
        ),
        Positioned.fill(
          bottom: 10,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                controller.adDetails!.images.length,
                (i) => _buildPoints(i),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPoints(int index) {
    return GestureDetector(
      onTap: () => controller.pageController.animateToPage(index,
          curve: Curves.ease, duration: Duration(milliseconds: 500)),
      child: Obx(
        () => AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          margin: EdgeInsets.symmetric(horizontal: 5),
          width: 15,
          height: 15,
          decoration: BoxDecoration(
              color: index == controller.currentSliderIndex
                  ? Get.theme.primaryColor
                  : Colors.grey.withOpacity(.7),
              borderRadius: BorderRadius.circular(30)),
        ),
      ),
    );
  }

  List<Widget> _buildField(String title, String value) {
    return [
      Padding(
        padding: const EdgeInsets.all(5),
        child: Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 15),
              ),
              Text(
                value,
                style: TextStyle(fontSize: 15),
              ),
            ],
          ),
        ),
      ),
      Divider(),
    ];
  }

  List<Widget> _buildFieldInLogic(String title, bool value) {
    return [
      Padding(
        padding: const EdgeInsets.all(5),
        child: Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 15),
              ),
              Text(
                value ? 'يوجد' : 'لا يوجد',
                style: TextStyle(fontSize: 15),
              ),
            ],
          ),
        ),
      ),
      Divider(),
    ];
  }

  Widget _buildRelatedAd(Ad ad) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: realStatusMapCard(
            imageurl: ad.images.isNotEmpty ? ad.images.first : '',
            realStausName: ad.type,
            realStausPrice: NumberFormat.decimalPattern()
                .format(int.tryParse(ad.price) ?? 0),
            realStausAddress: ad.area,
            realStaustollatCount: ad.bathroom,
            realStausBadCount: ad.room,
            realStausRoomsCount: ad.hall,
            realStaustime: ad.time,
            onTap: () => Get.toNamed(Routes.PROPERTY_VIEW,
                arguments: ad.id, preventDuplicates: false)),
      ),
    );
  }

  Widget _buildRating() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'تقييم الحي',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        RatingBarIndicator(
          rating: controller.adDetails!.areaRate,
          itemBuilder: (context, index) => Icon(
            Icons.star,
            color: Colors.amber,
          ),
          itemCount: 5,
          itemSize: 20.0,
          direction: Axis.horizontal,
        ),
      ],
    );
  }
}
