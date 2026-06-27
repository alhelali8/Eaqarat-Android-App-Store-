import 'dart:async';

import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/app/modules/home/controllers/home_controller.dart';
import 'package:eaqarat/domain/entity/current_auctions.dart';
import 'package:eaqarat/domain/entity/previous_auction.dart';
import 'package:eaqarat/domain/use_case/auction/add_auction_price.dart';
import 'package:eaqarat/domain/use_case/auction/get_current_auction.dart';
import 'package:eaqarat/domain/use_case/auction/get_previous_auctions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuctionController extends GetxController {
  final _getPreviousAuctions = Get.find<GetPreviousAuctions>();
  final _getCurrentAuction = Get.find<GetCurrentAuction>();
  final _addAuctionPrice = Get.find<AddAuctionPrice>();
  final _isCurrentAuctionSelected = Rx(true);

  final _higherPrice = RxDouble(0);
  final _isLoading = Rx(true);
  final _previousAuctions = RxList<PreviousAuction>();
  final _currentAuction = Rxn<CurrentAuction>();

  final _currentSliderIndex = Rx(0);
  final pageController = PageController();

  final priceController = TextEditingController();

  bool get isLoading => _isLoading.value;

  double get higherPrice => _higherPrice.value;

  List<PreviousAuction> get previousAuctions => _previousAuctions;

  CurrentAuction? get currentAuction => _currentAuction.value;

  int get currentSliderIndex => _currentSliderIndex.value;

  bool get isCurrentAuctionSelected => _isCurrentAuctionSelected.value;

  void setCurrentSliderIndex(int index) => _currentSliderIndex.value = index;

  void setIsCurrentAuctionSelected(bool value) =>
      _isCurrentAuctionSelected.value = value;

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    getData();
    _timer = Timer.periodic(Duration(seconds: 10), (timer) {
      getCurrentAuction();
    });
  }

  @override
  void onClose() {
    super.onClose();
    _timer?.cancel();
    priceController.dispose();
    pageController.dispose();
  }

  void getData() async {
    _isLoading.value = true;

    await getPreviousAuctions();
    await getCurrentAuction();

    _isLoading.value = false;
  }

  Future<void> getPreviousAuctions() async {
    (await _getPreviousAuctions(NoParams()))
        .fold(_handleFailure, _previousAuctions);
  }

  Future<void> getCurrentAuction() async {
    final user = Get.find<HomeController>().userData;

    if (user != null) {
      (await _getCurrentAuction(user.token))
          .fold(_handleFailure, _currentAuction);

      if (currentAuction != null) {
        double high = 0;
        currentAuction?.details.forEach((once) {
          if (once.price > high) high = once.price;
        });
        _higherPrice.value = high;
      }
    }
  }

  void addPrice() async {
    final user = Get.find<HomeController>().userData;
    if (user != null && currentAuction != null) {
      if ((double.tryParse(priceController.text) ?? 0) >=
          (higherPrice + currentAuction!.minPrice)) {
        (await _addAuctionPrice(AddAuctionPriceParams(
                token: user.token,
                auctionId: currentAuction!.id,
                value: double.tryParse(priceController.text) ?? 0)))
            .fold(_handleFailure, (r) {
          print(r);
          if (r) {
            Get.snackbar(
              'تم بنجاح',
              'تم بنجاح اضافة السعر ${priceController.text}',
              backgroundColor: Colors.green,
              colorText: Colors.white,
              duration: Duration(seconds: 30),
              snackPosition: SnackPosition.TOP,
            );
            priceController.clear();
            getCurrentAuction();
          }
        });
      } else
        _handleFailure(CustomFailure(
            'لا يجب ان يقل السعر عن ${higherPrice + currentAuction!.minPrice}'));
    }
  }

  void _handleFailure(Failure failure) {
    if (_isLoading.value) _isLoading.value = false;

    Get.snackbar(
      'خطأ',
      failure is CustomFailure ? failure.message : 'خطأ غير معروف',
      backgroundColor: Colors.red,
      colorText: Colors.white,
      duration: Duration(seconds: 30),
      snackPosition: SnackPosition.TOP,
    );
  }
}
