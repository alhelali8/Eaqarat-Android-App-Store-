class AppInfoModel {
  final String name;
  final String link;
  final String about;
  final String conditions;
  final String contact;

  AppInfoModel(
      {required this.name,
      required this.link,
      required this.about,
      required this.conditions,
      required this.contact});

  factory AppInfoModel.fromJson(Map<String, dynamic> map) => AppInfoModel(
        name: map['name'],
        link: map['link'],
        about: map['about'],
    conditions: map['condtions'],
        contact: map['contact'],
      );
}
