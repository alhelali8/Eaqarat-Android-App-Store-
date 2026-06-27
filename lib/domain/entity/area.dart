import 'package:eaqarat/data/model/area_model.dart';

class Area extends AreaModel {
  Area(
      {required int id,
      required String name,
      required double lat,
      required double long})
      : super(id: id, name: name, lat: lat, long: long);

  factory Area.fromModel(AreaModel areaModel) => Area(
      id: areaModel.id,
      name: areaModel.name,
      lat: areaModel.lat,
      long: areaModel.long);
}
