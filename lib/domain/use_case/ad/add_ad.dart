import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';
import 'package:uuid/uuid.dart';

class AddAd extends UseCase<bool, AddAdParams> {
  final AdRepository _repository;

  AddAd(this._repository);

  @override
  Future<Either<Failure, bool>> call(AddAdParams params) {
    return _repository.addAd(params);
  }
}

class AddAdParams {
  final String token;

  final bool isAd;
  final int propertyType;
  final int price;
  final int numberOfApartments;
  final int buildingSize;
  final int area;
  final int rooms;
  final int halls;
  final int bathrooms;

  final bool isAcceptedBank;
  final bool isCarEntranceExist;
  final bool isDriverRoomExist;
  final bool isMaidRoomExist;
  final bool isSwimmingPoolExist;
  final bool isFurnished;
  final bool isKitchenExist;
  final bool isAppendixExist;
  final bool isInnerStaircaseExist;
  final bool isManagementDelegation;

  final String coverage;
  final String site;
  final int propertyAge;
  final int streetWidth;
  final int officeNumber;
  final int size;
  final String officeName;
  final String officeReach;
  final String desc;
  final double late;
  final double long;

  final bool isFixedPrice;
  final List<String> images;
  final int? marketedId;

  final String? featuredTime; //day  week  month

  AddAdParams(
      {required this.token,
      required this.propertyType,
      required this.price,
      required this.numberOfApartments,
      required this.buildingSize,
      required this.area,
      required this.rooms,
      required this.halls,
      required this.bathrooms,
      required this.isAcceptedBank,
      required this.isCarEntranceExist,
      required this.isDriverRoomExist,
      required this.isMaidRoomExist,
      required this.isSwimmingPoolExist,
      required this.isFurnished,
      required this.isKitchenExist,
      required this.isAppendixExist,
      required this.isInnerStaircaseExist,
      required this.isManagementDelegation,
      required this.coverage,
      required this.site,
      required this.propertyAge,
      required this.streetWidth,
      required this.size,
      required this.officeName,
      required this.officeNumber,
      required this.officeReach,
      required this.desc,
      required this.late,
      required this.long,
      required this.images,
      required this.isAd,
      required this.isFixedPrice,
      this.marketedId,
      this.featuredTime});

  Future<FormData> toFormData() async {
    final data = {
      'type': isAd ? 'ad' : 'service',
      'type_id': propertyType,
      'price': price,
      'number_of_apartments': numberOfApartments,
      'building_size': buildingSize,
      'lat': late,
      'long': long,
      'bank': isAcceptedBank ? 1 : 0,
      'coverage': coverage,
      'room': rooms,
      'hall': halls,
      'bathroom': bathrooms,
      'car_entrance': isCarEntranceExist ? 1 : 0,
      'driver_room': isDriverRoomExist ? 1 : 0,
      'maid_room': isMaidRoomExist ? 1 : 0,
      'swimming_pool': isSwimmingPoolExist ? 1 : 0,
      'kitchen': isKitchenExist ? 1 : 0,
      'inner_staircase': isInnerStaircaseExist ? 1 : 0,
      'appendix': isAppendixExist ? 1 : 0,
      'furnished': isFurnished ? 1 : 0,
      'property_age': propertyAge,
      'street_view': streetWidth,
      'determine_area': size,
      'office_name': officeName,
      'office_num': officeNumber,
      'office_reach': officeReach,
      'des': desc,
      'interface': site,
      'price_type': isFixedPrice ? 1 : 0,
      'area_id': area,
      'featured': 0,
      'administration': 0,
      'featured_ad': 0
    };
    if (marketedId != null) data['marketed_id'] = marketedId!;
    if (featuredTime != null) {
      data['featured'] = 1;
      data['featured_type'] = featuredTime!;
    }

    final List<MultipartFile> files = [];
    for (final image in images) {
      files.add(await MultipartFile.fromFile(
        image,
        filename: Uuid().v1() + '.jpeg',
      ));
    }

    final formData = FormData.fromMap({
      ...data,
      "img[]": files,
    });

    return formData;
  }
}
