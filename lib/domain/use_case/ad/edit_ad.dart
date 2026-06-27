import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/repository/ad_repository.dart';
import 'package:uuid/uuid.dart';

class EditAd extends UseCase<bool, EditAdParams> {
  final AdRepository _repository;

  EditAd(this._repository);

  @override
  Future<Either<Failure, bool>> call(EditAdParams params) {
    return _repository.editAd(params);
  }
}

class EditAdParams {
  final int adId;
  final String token;

  final List<String> images;

  final bool isCarEntranceExist;
  final bool isDriverRoomExist;
  final bool isMaidRoomExist;
  final bool isSwimmingPoolExist;
  final bool isFurnished;
  final bool isKitchenExist;
  final bool isAppendixExist;
  final bool isInnerStaircaseExist;

  final int price;
  final int priceReduction;

  EditAdParams(
      {required this.adId,
      required this.token,
      required this.images,
      required this.isCarEntranceExist,
      required this.isDriverRoomExist,
      required this.isMaidRoomExist,
      required this.isSwimmingPoolExist,
      required this.isFurnished,
      required this.isKitchenExist,
      required this.isAppendixExist,
      required this.isInnerStaircaseExist,
      required this.price,
      required this.priceReduction});

  Future<FormData> toFormData() async {
    final data = {
      'price': price > 0 ? price : priceReduction,
      'price_type': price == 0 ? 1 : 0,
      'car_entrance': isCarEntranceExist ? 1 : 0,
      'driver_room': isDriverRoomExist ? 1 : 0,
      'maid_room': isMaidRoomExist ? 1 : 0,
      'swimming_pool': isSwimmingPoolExist ? 1 : 0,
      'kitchen': isKitchenExist ? 1 : 0,
      'inner_staircase': isInnerStaircaseExist ? 1 : 0,
      'appendix': isAppendixExist ? 1 : 0,
      'furnished': isFurnished ? 1 : 0,
      '_method' : 'put'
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
