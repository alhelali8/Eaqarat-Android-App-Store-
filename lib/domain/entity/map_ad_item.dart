import 'dart:typed_data';

import 'package:eaqarat/data/model/map_ad_item_model.dart';

class MapAdItem extends MapAdItemModel {
  late Uint8List markerData;

  MapAdItem(
      {required int id,
      required List<String> images,
      required int status,
      required String type,
      required String price,
      required double lat,
      required double long,
      required bool isFeaturedAd,
      required bool isFavorite})
      : super(
          id: id,
          images: images,
          status: status,
          type: type,
          price: price,
          lat: lat,
          long: long,
          isFeaturedAd: isFeaturedAd,
          isFavorite: isFavorite,
        );

  factory MapAdItem.fromModel(MapAdItemModel mapAdModel) => MapAdItem(
      id: mapAdModel.id,
      images: mapAdModel.images,
      status: mapAdModel.status,
      type: mapAdModel.type,
      price: mapAdModel.price,
      lat: mapAdModel.lat,
      long: mapAdModel.long,
      isFeaturedAd: mapAdModel.isFeaturedAd,
      isFavorite: mapAdModel.isFavorite);
}
