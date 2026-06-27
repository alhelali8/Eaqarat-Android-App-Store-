import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';
import 'package:uuid/uuid.dart';

class AddService extends UseCase<bool, AddServiceParams> {
  final AdRepository _repository;

  AddService(this._repository);

  @override
  Future<Either<Failure, bool>> call(AddServiceParams params) {
    return _repository.addService(params);
  }
}

class AddServiceParams {
  final String token;
  final int serviceId;

  final bool isCarEntranceExist;
  final bool isDriverRoomExist;
  final bool isMaidRoomExist;
  final bool isSwimmingPoolExist;
  final bool isFurnished;
  final bool isKitchenExist;
  final bool isAppendixExist;
  final bool isInnerStaircaseExist;

  final String officeName;
  final int officeNumber;
  final String officeReach;
  final String desc;

  final bool isFixedPrice;
  final List<String> images;

  final int price;
  final double late;
  final double long;

  AddServiceParams({
    required this.token,
    required this.price,
    required this.isCarEntranceExist,
    required this.isDriverRoomExist,
    required this.isMaidRoomExist,
    required this.isSwimmingPoolExist,
    required this.isFurnished,
    required this.isKitchenExist,
    required this.isAppendixExist,
    required this.isInnerStaircaseExist,
    required this.officeName,
    required this.officeReach,
    required this.desc,
    required this.images,
    required this.officeNumber,
    required this.serviceId,
    required this.isFixedPrice,
    required this.long,
    required this.late,
  });

  Future<FormData> toFormData() async {
    final data = {
      'type': 'service',
      'service_id' : serviceId,
      'price': price,
      'car_entrance': isCarEntranceExist ? 1 : 0,
      'driver_room': isDriverRoomExist ? 1 : 0,
      'maid_room': isMaidRoomExist ? 1 : 0,
      'swimming_pool': isSwimmingPoolExist ? 1 : 0,
      'kitchen': isKitchenExist ? 1 : 0,
      'inner_staircase': isInnerStaircaseExist ? 1 : 0,
      'appendix': isAppendixExist ? 1 : 0,
      'furnished': isFurnished ? 1 : 0,
      'office_name': officeName,
      'office_num': officeNumber,
      'office_reach': officeReach,
      'des': desc,
      'price_type': isFixedPrice ? 1 : 0,
      'featured': 0,
      'administration': 0,
      'featured_ad': 0,
      'lat' : late,
      'long' : long,
      'area_id' : 1,
      'type_id' : 1
    };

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
