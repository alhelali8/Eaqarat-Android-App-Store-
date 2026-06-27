import 'package:eaqarat/data/model/map_ad_details_model.dart';

class MapAdBrief extends MapAdDetailsModel {
  MapAdBrief(
      {required int id,
      required String img,
      required int status,
      required String type,
      required String price,
      required int bathroom,
      required int room,
      required int hall,
      required String area,
      required String time,
      required bool isFavourite})
      : super(
            id: id,
            img: img,
            status: status,
            type: type,
            price: price,
            bathroom: bathroom,
            room: room,
            hall: hall,
            area: area,
            time: time,
            isFavourite: isFavourite);

  factory MapAdBrief.fromModel(MapAdDetailsModel mapAdDetailsModel) =>
      MapAdBrief(
          id: mapAdDetailsModel.id,
          img: mapAdDetailsModel.img,
          status: mapAdDetailsModel.status,
          type: mapAdDetailsModel.type,
          price: mapAdDetailsModel.price,
          bathroom: mapAdDetailsModel.bathroom,
          room: mapAdDetailsModel.room,
          hall: mapAdDetailsModel.hall,
          area: mapAdDetailsModel.area,
          time: mapAdDetailsModel.time,
          isFavourite: mapAdDetailsModel.isFavourite);
}
