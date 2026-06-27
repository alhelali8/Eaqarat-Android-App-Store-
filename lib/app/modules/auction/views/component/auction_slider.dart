import 'package:cached_network_image/cached_network_image.dart';
import 'package:eaqarat/app/modules/%20auction/controllers/auction_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuctionSlider extends StatelessWidget {
  final AuctionController controller;
  final List<String> sliderImages;

  const AuctionSlider(
      {Key? key, required this.sliderImages, required this.controller})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Stack(
          fit: StackFit.loose,
          children: [
            SizedBox(
              width: double.infinity,
              height: 250,
              child: PageView(
                controller: controller.pageController,
                onPageChanged: controller.setCurrentSliderIndex,
                children: sliderImages
                    .map((e) => CachedNetworkImage(
                          imageUrl: e,
                          width: double.infinity,
                          height: double.infinity,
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
                      sliderImages.length, (i) => _buildPoints(i)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPoints(int index) {
    return GestureDetector(
      onTap: () => controller.pageController.animateToPage(index,
          curve: Curves.ease, duration: const Duration(milliseconds: 500)),
      child: Obx(
        () => AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          margin: const EdgeInsets.symmetric(horizontal: 5),
          width: 10,
          height: 10,
          decoration: BoxDecoration(
              color: index == controller.currentSliderIndex
                  ? Get.theme.primaryColor
                  : Colors.white.withOpacity(.7),
              borderRadius: BorderRadius.circular(30)),
        ),
      ),
    );
  }
}
