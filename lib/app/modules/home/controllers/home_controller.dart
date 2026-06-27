import 'dart:typed_data';
import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/domain/entity/area.dart';
import 'package:eaqarat/domain/entity/area_details.dart';
import 'package:eaqarat/domain/entity/category.dart';
import 'package:eaqarat/domain/entity/map_ad_brief.dart';
import 'package:eaqarat/domain/entity/map_ads.dart';
import 'package:eaqarat/domain/entity/marketer.dart';
import 'package:eaqarat/domain/entity/user_data.dart';
import 'package:eaqarat/domain/use_case/account/verify_account.dart';
import 'package:eaqarat/domain/use_case/auth/get_areas.dart';
import 'package:eaqarat/domain/use_case/auth/get_user_data_locally.dart';
import 'package:eaqarat/domain/use_case/auth/set_user_data_locally.dart';
import 'package:eaqarat/domain/use_case/home/follow_marketer.dart';
import 'package:eaqarat/domain/use_case/home/get_area_details.dart';
import 'package:eaqarat/domain/use_case/home/get_cities.dart';
import 'package:eaqarat/domain/use_case/home/get_follow_marketers.dart';
import 'package:eaqarat/domain/use_case/home/get_map_ad_brief.dart';
import 'package:eaqarat/domain/use_case/home/get_map_ads.dart';
import 'package:eaqarat/domain/use_case/home/get_marketers.dart';
import 'package:eaqarat/domain/use_case/home/get_services.dart';
import 'package:eaqarat/domain/use_case/home/get_types.dart';
import 'package:eaqarat/domain/use_case/home/rating_area.dart';
import 'package:eaqarat/domain/use_case/home/un_follow_marketer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;
import 'package:eaqarat/app/modules/home/views/component/marker_painter.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomeController extends GetxController {
  final _getUserDataLocally = Get.find<GetUserDataLocally>();
  final _getMapAds = Get.find<GetMapAds>();
  final _getTypes = Get.find<GetTypes>();
  final _getServices = Get.find<GetServices>();
  final _getCities = Get.find<GetCities>();
  final _getAreas = Get.find<GetAreas>();
  final _getAreaDetails = Get.find<GetAreaDetails>();
  final _getMapAdBrief = Get.find<GetMapAdBrief>();
  final _getMarketers = Get.find<GetMarketers>();
  final _getFollowMarketers = Get.find<GetFollowMarketers>();
  final _followMarketer = Get.find<FollowMarketer>();
  final _unFollowMarketer = Get.find<UnFollowMarketer>();
  final _ratingArea = Get.find<RatingArea>();
  final _verifyAccount = Get.find<VerifyAccount>();
  final _setUserLocally = Get.find<SetUserDataLocally>();

  final _isMapLoading = Rx(false);

  final _isLoading = Rx(true);
  final _mapAds = Rxn<MapAds>();
  final _types = RxList<Category>();
  final _services = RxList<Category>();
  final _cities = RxList<Category>();
  final _areas = RxList<Area>();
  final _marketers = RxList<Marketer>();

  final _currentArea = Rxn<Area>();
  final _currentType = Rx(0);
  final _currentMapAdBrief = Rxn<MapAdBrief>();
  final _currentAreaDetails = Rxn<AreaDetails>();
  final _isRatingAreaShow = Rx(true);

  UserData? userData;

  bool get isLoading => _isLoading.value;

  List<Marketer> get marketers => _marketers;

  MapAds? get mapAds => _mapAds.value;

  List<Category> get types => _types;

  List<Category> get services => _services;

  List<Category> get cities => _cities;

  List<Area> get areas => _areas;

  Area? get currentArea => _currentArea.value;

  int get currentType => _currentType.value;

  AreaDetails? get currentAreaDetails => _currentAreaDetails.value;

  bool get isRatingAreaShow => _isRatingAreaShow.value;

  MapAdBrief? get currentMapAdBrief => _currentMapAdBrief.value;

  bool get isMapLoading => _isMapLoading.value;

  bool _isAreaChanged = true;

  List<Marketer> followersMarketers = [];

  CameraPosition? cameraPosition;
  GoogleMapController? googleMapController;

  String? ratingComment;
  double? areaRating, servicesRating;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  void changeCurrentType(int index) {
    if (index == 0)
      Get.toNamed(Routes.cities);
    else if (index != currentType) {
      _currentType.value = index;
      getMapAds();
    }
  }

  void changeCurrentArea(int id) {
    if (id != currentArea?.id) {
      _currentArea.value = areas.firstWhere((e) => e.id == id);
      _isAreaChanged = true;
      getMapAds();
    }
  }

  void changeIsRatingAreaShow(bool value) {
    _isRatingAreaShow.value = value;
  }

  Future<void> getCurrentAreaDetails() async {
    if (_isAreaChanged && currentArea != null) {
      _isRatingAreaShow.value = true;
      (await _getAreaDetails(currentArea!.id)).fold(_handleFailure, (r) {
        _currentAreaDetails.value = r;
        _isAreaChanged = false;
      });
    }
  }

  void loadData() async {
    if (!isLoading) _isLoading.value = true;
    userData = _getUserDataLocally(NoParams());
    await getTypes();
    await getAreas();
    getMapAds();
    getMarketers();
    getFollowMarketers();
    getServices();
    getCities();
  }

  void getMapAds() async {
    if (!isMapLoading) _isMapLoading.value = true;

    (await (_getMapAds(GetMapAdsParams(
            area: currentArea?.id,
            type: currentType > 0 ? currentType : null))))
        .fold(_handleFailure, (r) async {
      for (final item in r.items) {
        item.markerData =
            await _getAdMarkerData(int.parse(item.price), item.isFeaturedAd);
      }

      final _cameraPosition = CameraPosition(
          target: LatLng(
            r.items.isNotEmpty ? r.items.first.lat : 24.774265,
            r.items.isNotEmpty ? r.items.first.long : 46.738586,
          ),
          zoom: 10);
      // TODO map zoom
      cameraPosition = _cameraPosition;
      _mapAds.value = r;
      if (googleMapController != null) {
        googleMapController!
            .moveCamera(CameraUpdate.newCameraPosition(_cameraPosition));
      }

      if (isMapLoading) _isMapLoading.value = false;
    });
  }

  Future<void> getTypes() async {
    (await _getTypes(NoParams())).fold(_handleFailure, (v) {
      v.insert(0, Category(id: 0, name: 'الكل'));
      _types.value = v;
    });
  }

  void getServices() async {
    (await _getServices(NoParams())).fold(_handleFailure, _services);
  }

  void getCities() async {
    (await _getCities(NoParams())).fold(_handleFailure, _cities);
  }

  Future<void> getAreas() async {
    (await _getAreas(NoParams())).fold(_handleFailure, (v) {
      if (userData != null) {
        _currentArea.value =
            v.firstWhereOrNull((e) => e.id == userData!.id) ?? v.first;
      } else if (v.isNotEmpty) {
        _currentArea.value = v.first;
      }
      _areas.value = v;
    });
  }

  Future<void> getMapAdBrief(int adId) async {
    if (currentMapAdBrief?.id != adId) {
      return (await _getMapAdBrief(adId))
          .fold(_handleFailure, _currentMapAdBrief);
    }
  }

  void sendRate() async {
    if (currentArea != null && userData != null) {
      (await _ratingArea(RatingAreaParams(
              token: userData!.token,
              area: currentArea!.id,
              areaRating: areaRating ?? 5,
              servicesRating: servicesRating ?? 5,
              comment: ratingComment ?? '')))
          .fold(_handleFailure, (r) {
        _currentAreaDetails.value?.reviews.add(r);
        _currentAreaDetails.refresh();
        Get.defaultDialog(
            title: 'نجاح!',
            middleText: 'تم بنجاح تفييم المنطقة',
            textConfirm: 'حسنا',
            onConfirm: Get.back,
            confirmTextColor: Colors.white);
      });
    }
  }

  Future<Uint8List> _getAdMarkerData(int price, bool isFeaturedAd) async {
    final priceInMillion = price / 1000000;
    final priceInThousands = price / 1000;

    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder);
    final painter = MarkerPainter(
        label: priceInMillion > .99
            ? '${priceInMillion.toStringAsFixed(0)} مليون'
            : priceInThousands > .99
                ? '${priceInThousands.toStringAsFixed(0)} الف'
                : price.toString(),
        color: isFeaturedAd ? Color(0xffCE950D) : Colors.blue);
    painter.paint(canvas, Size(200, 70));

    final image = await recorder.endRecording().toImage(200, 70);

    return (await image.toByteData(format: ui.ImageByteFormat.png))!
        .buffer
        .asUint8List();
  }

  void getMarketers() async {
    if (!isLoading) _isLoading.value = true;
    (await _getMarketers(NoParams())).fold(_handleFailure, _marketers);
    if (isLoading) _isLoading.value = false;
  }

  void getFollowMarketers() async {
    if (userData != null) {
      (await _getFollowMarketers(userData!.token)).fold(_handleFailure, (v) {
        followersMarketers = v;
        _marketers.refresh();
      });
    }
  }

  void followMarketer(Marketer marketer) async {
    if (userData != null) {
      _followMarketer(FollowMarketerParams(userData!.token, marketer.id));
      followersMarketers.add(marketer);
      _marketers.refresh();
    }
  }

  void unFollowMarketer(int id) async {
    if (userData != null) {
      followersMarketers.removeWhere((e) => e.id == id);
      _marketers.refresh();
      await _unFollowMarketer(FollowMarketerParams(userData!.token, id));
    }
  }

  void showActiveAccountDialog() {
    Get.defaultDialog(
      title: 'توثيق الحساب ',
      content: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(
            color: Colors.grey,
          ),
          sizedBoxH10(),
          Text('عند توثيق الحساب ستحصل على'),
          sizedBoxH20(),
          Text(' أولوية ظهور اعلاناتك ظهور شارة حساب موثق على ملفك'),
          sizedBoxH10(),
          Divider(
            color: Colors.grey,
          ),
        ],
      ),
      actions: [
        TextButton(
          child: Text('لاحقا'),
          onPressed: () {
            Get.back();
          },
        ),
        TextButton(
          child: Text('توثيق الحساب'),
          onPressed: () {
            Get.back();
            String? facilityName, realEstateAdvertiserNumber;

            Get.dialog(AlertDialog(
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    onChanged: (v) => realEstateAdvertiserNumber = v,
                    maxLines: 1,
                    decoration: InputDecoration(
                      helperText: 'رقم المعلن العقاري',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextField(
                    onChanged: (v) => facilityName = v,
                    maxLines: 1,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      helperText: 'اسم الشركة',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextButton(
                      onPressed: () {
                        final number =
                            int.tryParse(realEstateAdvertiserNumber ?? '') ?? 0;
                        if (facilityName != null &&
                            facilityName!.length > 3 &&
                            number > 0) {
                          Get.back();
                          verifyAccount(facilityName!, number);
                        }
                      },
                      child: Text('توثيق'))
                ],
              ),
            ));
          },
        ),
      ],
    );
  }

  void verifyAccount(
      String facilityName, int realEstateAdvertiserNumber) async {
    if (userData != null) {
      (await _verifyAccount(VerifyAccountParams(
              token: userData!.token,
              realEstateAdvertiserNumber: realEstateAdvertiserNumber,
              facilityName: facilityName)))
          .fold(_handleFailure, (r) async {
        if (r) {
          userData!.type = 'marketed';
          userData!.facilityName = facilityName;
          userData!.realEstateAdvertiserNumber =
              realEstateAdvertiserNumber.toString();
          await _setUserLocally(userData);

          Get.back();

          Get.defaultDialog(
              title: 'تم توثيق الحساب',
              middleText: 'تم توثيق الحساب بنجاح',
              textCancel: 'حسنا');
        }
      });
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
