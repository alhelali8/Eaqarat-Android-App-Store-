import 'package:eaqarat/data/model/ad_model.dart';

class AdDetailsModel {
  AdDetailsModel(
      {required this.id,
      required this.images,
      required this.status,
      required this.type,
      required this.price,
      required this.numberOfApartments,
      required this.countView,
      required this.des,
      required this.area,
      required this.areaId,
      required this.service,
      required this.lat,
      required this.long,
      required this.bank,
      required this.bathroom,
      required this.coverage,
      required this.room,
      required this.hall,
      required this.adInterface,
      required this.carEntrance,
      required this.driverRoom,
      required this.maidRoom,
      required this.swimmingPool,
      required this.kitchen,
      required this.innerStaircase,
      required this.appendix,
      required this.furnished,
      required this.propertyAge,
      required this.streetView,
      required this.determineArea,
      required this.officeName,
      required this.officeNum,
      required this.officeReach,
      required this.featured,
      required this.administration,
      required this.featuredAd,
      required this.userId,
      required this.userName,
      required this.userPhone,
      required this.userImg,
      required this.favourite,
      required this.relatedAds,
      required this.isFixedPrice,
      required this.areaRate});

  int id;
  Map<int, String> images;
  int status;
  String type;
  int price;
  int numberOfApartments;
  bool isFixedPrice;
  int countView;
  String des;
  String area;
  int areaId;
  String? service;
  double lat;
  double long;
  int bank;
  int bathroom;
  String coverage;
  int room;
  int hall;
  String adInterface;
  int carEntrance;
  int driverRoom;
  int maidRoom;
  int swimmingPool;
  int kitchen;
  int innerStaircase;
  int appendix;
  int furnished;
  int propertyAge;
  int streetView;
  int determineArea;
  String officeName;
  String officeNum;
  String officeReach;
  int featured;
  int administration;
  int featuredAd;
  int userId;
  String userName;
  String userPhone;
  String userImg;
  int favourite;

  double areaRate;
  List<AdModel> relatedAds;

  factory AdDetailsModel.fromJson(Map<String, dynamic> json) {

    final Map<int, String> _images = {};

    for (final image in (json['ad']["img"] as List)) {
      _images[image['id']] = image['path'];
    }

    return AdDetailsModel(
      id: json['ad']["id"],
      images: _images,
      status: json['ad']["status"],
      type: json['ad']["type"],
      price: int.tryParse(json['ad']["price"]) ?? 0,
      isFixedPrice: json['ad']["price_type"] == 0,
      numberOfApartments: json['ad']["number_of_apartments"] ?? 0,
      countView: json['ad']["count_view"],
      des: json['ad']["des"],
      area: json['ad']["area"],
      areaId: json['ad']["area_id"],
      service: json['ad']["service"],
      lat: double.tryParse(json['ad']["lat"]) ?? 0,
      long: double.tryParse(json['ad']["long"]) ?? 0,
      bank: json['ad']["bank"],
      areaRate: double.tryParse(json['ad']["area_rate"].toString()) ?? 0,
      bathroom: json['ad']["bathroom"],
      coverage: json['ad']["coverage"],
      room: json['ad']["room"],
      hall: json['ad']["hall"],
      adInterface: json['ad']["interface"],
      carEntrance: json['ad']["car_entrance"],
      driverRoom: json['ad']["driver_room"],
      maidRoom: json['ad']["maid_room"],
      swimmingPool: json['ad']["swimming_pool"],
      kitchen: json['ad']["kitchen"],
      innerStaircase: json['ad']["inner_staircase"],
      appendix: json['ad']["appendix"],
      furnished: json['ad']["furnished"],
      propertyAge: json['ad']["property_age"],
      streetView: json['ad']["street_view"],
      determineArea: json['ad']["determine_area"],
      officeName: json['ad']["office_name"],
      officeNum: json['ad']["office_num"],
      officeReach: json['ad']["office_reach"],
      featured: json['ad']["featured"],
      administration: json['ad']["administration"],
      featuredAd: json['ad']["featured_ad"],
      userId: json['ad']["user_id"],
      userName: json['ad']["user_name"],
      userPhone: json['ad']["user_phone"],
      userImg: json['ad']["user_img"],
      favourite: json['ad']["favourite"],
      relatedAds: (json['related_ads'] as List)
          .map((e) => AdModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "img": images,
        "status": status,
        "type": type,
        "price": price,
        "count_view": countView,
        "des": des,
        "area": area,
        "area_id": areaId,
        "service": service,
        "lat": lat,
        "long": long,
        "bank": bank,
        "bathroom": bathroom,
        "coverage": coverage,
        "room": room,
        "hall": hall,
        "interface": adInterface,
        "car_entrance": carEntrance,
        "driver_room": driverRoom,
        "maid_room": maidRoom,
        "swimming_pool": swimmingPool,
        "kitchen": kitchen,
        "inner_staircase": innerStaircase,
        "appendix": appendix,
        "furnished": furnished,
        "property_age": propertyAge,
        "street_view": streetView,
        "determine_area": determineArea,
        "office_name": officeName,
        "office_num": officeNum,
        "office_reach": officeReach,
        "featured": featured,
        "administration": administration,
        "featured_ad": featuredAd,
        "user_id": userId,
        "user_name": userName,
        "user_phone": userPhone,
        "user_img": userImg,
        "favourite": favourite,
      };
}
