import 'package:eaqarat/data/model/marketer_model.dart';

class Marketer extends MarketerModel {
  Marketer({required int id, required String name, required String img})
      : super(id: id, name: name, img: img);

  factory Marketer.fromModel(MarketerModel marketerModel) => Marketer(
      id: marketerModel.id, name: marketerModel.name, img: marketerModel.img);
}
