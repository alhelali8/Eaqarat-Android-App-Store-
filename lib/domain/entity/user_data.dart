import 'package:eaqarat/data/model/user_data_model.dart';

class UserData extends UserDataModel {
  UserData(
      {required int id,
      required String type,
      required String img,
      required String name,
      required int followers,
      required String joinDate,
      required int areaId,
      required String token})
      : super(
            id: id,
            type: type,
            img: img,
            name: name,
            followers: followers,
            joinDate: joinDate,
            areaId: areaId,
            token: token);

  factory UserData.fromModel(UserDataModel userDataModel) => UserData(
      token: userDataModel.token,
      name: userDataModel.name,
      id: userDataModel.id,
      followers: userDataModel.followers,
      img: userDataModel.img,
      joinDate: userDataModel.joinDate,
      areaId: userDataModel.areaId,
      type: userDataModel.type);
}
