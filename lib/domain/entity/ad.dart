import 'package:eaqarat/data/model/ad_model.dart';

class Ad extends AdModel {
  Ad(
      {required int id,
      required List<String> images,
      required int status,
      required String type,
      required String price,
      required int bathroom,
      required int room,
      required int hall,
      required String area,
      required String time,
      required bool isFavourite,
      required bool isFeatureAd})
      : super(
            id: id,
            images: images,
            status: status,
            type: type,
            price: price,
            bathroom: bathroom,
            room: room,
            hall: hall,
            area: area,
            time: time,
            isFavourite: isFavourite,
            isFeatureAd: isFeatureAd);

  factory Ad.fromModel(AdModel adModel) => Ad(
      id: adModel.id,
      images: adModel.images,
      status: adModel.status,
      type: adModel.type,
      price: adModel.price,
      bathroom: adModel.bathroom,
      room: adModel.room,
      hall: adModel.hall,
      area: adModel.area,
      time: adModel.time,
      isFavourite: adModel.isFavourite,
      isFeatureAd: adModel.isFeatureAd);
}
