class UserDataModel {
  final int id;
  String type;
  final String token;
  String img;
  String name;
  int followers;
  String joinDate;
  String? realEstateAdvertiserNumber;
  String? facilityName;
  int areaId;

  UserDataModel(
      {required this.id,
      required this.type,
      required this.img,
      required this.name,
      required this.followers,
      required this.joinDate,
      required this.token,
      required this.areaId,
      this.realEstateAdvertiserNumber,
      this.facilityName});

  factory UserDataModel.fromJson(Map<String, dynamic> json) => UserDataModel(
      id: json['data']['id'],
      type: json['data']['type'],
      img: json['data']['img'],
      name: json['data']['name'],
      followers: json['data']['followers'],
      joinDate: json['data']['joinDate'],
      realEstateAdvertiserNumber: json['data']['realEstateAdvertiserNumber'],
      facilityName: json['data']['facilityName'],
      areaId: json['data']['area_id'],
      token: json['token'] ?? '');

  factory UserDataModel.fromMap(Map<String, dynamic> map) => UserDataModel(
      id: map['id'],
      type: map['type'],
      img: map['img'],
      name: map['name'],
      followers: map['followers'],
      joinDate: map['joinDate'],
      realEstateAdvertiserNumber: map['realEstateAdvertiserNumber'],
      facilityName: map['facilityName'],
      areaId: map['area_id'],
      token: map['token']);

  Map<String, dynamic> toMap() => {
        'id': this.id,
        'type': this.type,
        'img': this.img,
        'name': this.name,
        'followers': this.followers,
        'joinDate': this.joinDate,
        'realEstateAdvertiserNumber': this.realEstateAdvertiserNumber,
        'facilityName': this.facilityName,
        'token': this.token,
        'area_id': this.areaId
      };
}
