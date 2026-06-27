import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/Helper/WidgetShareApp/WidgetShareApp.dart';
import 'package:eaqarat/Helper/WidgetShareApp/myTextFieldOutline.dart';
import 'package:eaqarat/Helper/WidgetShareApp/myTextFieldUnder.dart';
import 'package:eaqarat/app/modules/%20auction/controllers/auction_controller.dart';
import 'package:eaqarat/app/modules/%20auction/views/component/auction_slider.dart';
import 'package:eaqarat/app/modules/home/controllers/home_controller.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/data/model/current_auction_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuctionView extends GetView<AuctionController> {
  AuctionView({Key? key}) : super(key: key);

  final homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){FocusScope.of(context).requestFocus(FocusNode());},
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            elevation: 0,
            title: Text('المزاد العقاري'),
            bottom: TabBar(
              labelColor: Colors.blue,
              unselectedLabelColor: Colors.grey,
              onTap: (v) {
                controller.setIsCurrentAuctionSelected(v == 0);
              },
              tabs: [
                Tab(text: 'المزاد الحالي'),
                Tab(
                  text: 'المزادات السابقة',
                ),
              ],
            ),
          ),

          body: Obx(
            () => controller.isLoading
                ? Center(
                    child: CircularProgressIndicator.adaptive(),
                  )
                : TabBarView(
                    children: [
                      _buildCurrentAuction(),
                      _buildPreviousAuctions(),
                    ],
                  ),
          ),
          bottomSheet: Obx(() => !controller.isCurrentAuctionSelected ||
                  homeController.userData == null ||
                  controller.currentAuction?.status != 2
              ? SizedBox()
              : _buildPriceInput()),
        ),
      ),
    );
  }

  Widget _buildCurrentAuction() {
    return homeController.userData == null
        ? Center(
            child: TextButton(
                onPressed: () => Get.toNamed(Routes.LOGIN),
                child: Text('سجل دخول أولا')),
          )
        : controller.currentAuction == null
            ? SizedBox()
            : SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    Column(
                      children: [
                        AuctionSlider(
                          sliderImages: controller.currentAuction!.images,
                          controller: controller,
                        ),
                        SizedBox(height: 10,),

                        //==== تفاصيل وسعر المزادد======
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          margin: const EdgeInsets.symmetric(horizontal: 10,vertical: 4),
                          decoration: BoxDecoration(
                              color: Colors.blue.shade100,
                              borderRadius: BorderRadius.circular(10)
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [

                              An.buttonElevated(
                                name: "تفاصيل المزاد",
                                radius: 20,
                                width: 150,
                                height: 40,
                                fontFamily: fontFamily,
                                onPressed: () => Get.toNamed(
                                  Routes.PROPERTY_VIEW,
                                  arguments: controller.currentAuction!.adId
                              ),),

                              const SizedBox(width: 20),

                              Row(
                                children: [
                                  An.text("أعلي سعر",size: 18,fontWeight: FontWeight.bold),
                                  const SizedBox(width: 5),
                                  An.text("${controller.higherPrice}",size: 25,fontWeight: FontWeight.bold,color: Colors.blue),
                                  const SizedBox(width: 5),
                                  An.text("دينار",size: 14,),
                                ],
                              ),
                            ],
                          ),
                        ),

                        //==== تاريخ بداية وانتهاء المزاد======
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          margin: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade100,
                            borderRadius: BorderRadius.circular(10)
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [

                              Expanded(
                                child: Column(
                                  children: [
                                    An.text("تاريخ البداية"),
                                    An.text("${controller.currentAuction?.stateDate}",fontWeight: FontWeight.bold,size: 15)
                                  ],
                                ),
                              ),

                             Container(height: 60,color: Colors.blue,width: 2),

                              Expanded(
                                child: Column(
                                  children: [
                                    An.text("تاريخ الانتهاء"),
                                    An.text("${controller.currentAuction?.endDate}",fontWeight: FontWeight.bold,size: 15)
                                  ],
                                ),
                              ),

                            ],
                          ),
                        ),
                        const SizedBox(height: 10),

                        ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: controller.currentAuction!.details.length,
                            itemBuilder: (_, index) => _buildAuctionUser(controller.currentAuction!.details[index])
                        )
                      ],
                    ),
                    SizedBox(
                      height: 100,
                    ),
                  ],
                ),
              );
  }

  Widget _buildPreviousAuctions() {
    return ListView.builder(
      itemCount: controller.previousAuctions.length,
      itemBuilder: (_, index) {
        final previousAuction = controller.previousAuctions[index];
        return GestureDetector(
          onTap: () => Get.toNamed(Routes.PROPERTY_VIEW,
              arguments: previousAuction.adId),
          child: Card(
            margin: const EdgeInsets.all(10),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  An.imageCached(
                      image: previousAuction.images.isNotEmpty
                          ? previousAuction.images.first
                          : '',
                      height: 110,
                      width: 100,
                      radius: 10,
                      fit: BoxFit.fill),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: Get.width * .70,
                          child: Row(
                            children: [
                              An.text('اسم العقار',
                                  size: 10, color: Colors.grey),
                              Spacer(),
                              An.text(
                                  'تاريخ المزاد ${previousAuction.stateDate}',
                                  size: 12,
                                  color: Colors.grey),
                            ],
                          ),
                        ),
                        An.text(previousAuction.type),
                        SizedBox(
                          height: 30,
                        ),
                        SizedBox(
                          width: Get.width * .70,
                          child: Row(
                            children: [
                              An.text('اسم المشتري', size: 10, color: Colors.grey),
                              Spacer(),
                              An.text('السعر', size: 12, color: Colors.grey),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: Get.width * .70,
                          child: Row(
                            children: [
                              An.text(previousAuction.userName,
                                  fontWeight: FontWeight.w700, size: 16),
                              Spacer(),
                              An.text(' ${previousAuction.userPrice}ريال',
                                  fontWeight: FontWeight.w700, size: 20),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAuctionUser(CurrentAuctionModelDetailsModel data) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 13,vertical: 2),
      decoration: BoxDecoration(
        color: Colors.blueGrey.shade50,
        borderRadius: BorderRadius.circular(10)
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            An.text(
              data.userName,
              size: 16,
            ),
            Row(
              children: [
                An.text('${data.price}', size: 18, fontWeight: FontWeight.w400),
                const SizedBox(width: 5),
                An.text('ريال', size: 13),
              ],
            ),

          ],
        ),
      ),
    );
  }

  Widget _buildPriceInput() {
    return Container(
      margin: const EdgeInsets.only(bottom: 30,top: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: controller.addPrice,
            child: CircleAvatar(
              maxRadius: 25,
              child: Icon(Icons.send),
            ),
          ),
          const SizedBox(width: 10),

          SizedBox(
            height: 50,
            width: Get.width *.75,
            child: MyTextFieldOutline(
              borderRadius: 10,
              filled: true,
              colorfill: Colors.blueGrey.shade50,
              controller: controller.priceController,
              textInputType:TextInputType.number,
              maxLines: 1,
              hint: "ادخل المبلغ",
            ),
          ),



        ],
      ),
    );
  }
// status 2
}
