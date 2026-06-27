import 'package:eaqarat/data/model/app_info_model.dart';

class AppInfo extends AppInfoModel {
  AppInfo(
      {required String name,
      required String link,
      required String about,
      required String conditions,
      required String contact})
      : super(
            name: name,
            link: link,
            about: about,
            conditions: conditions,
            contact: contact);

  factory AppInfo.fromModel(AppInfoModel appInfoModel) => AppInfo(
      name: appInfoModel.name,
      link: appInfoModel.link,
      about: appInfoModel.about,
      conditions: appInfoModel.conditions,
      contact: appInfoModel.contact);
}
