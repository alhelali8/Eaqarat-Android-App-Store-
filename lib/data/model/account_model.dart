import 'account_ad_model.dart';

class AccountModel {

  final int id;
  final String type;
  String img;
  String name;
  final int followers;
  final String joinDate;
  String realEstateAdvertiserNumber;
  String facilityName;
  final List<AccountAdModel> ads;
  final List<AccountAdModel> featuredAds;
  final bool isActiveAccount = true; // TODO get active account

  AccountModel(
      {required this.id,
      required this.type,
      required this.img,
      required this.name,
      required this.followers,
      required this.joinDate,
      required this.realEstateAdvertiserNumber,
      required this.facilityName,
      required this.ads,
      required this.featuredAds});

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'img': img,
        'name': name,
        'followers': followers,
        'joinDate': joinDate,
        'realEstateAdvertiserNumber': realEstateAdvertiserNumber,
        'facilityName': facilityName,
        'ads': ads.map((e) => e.toMap()).toList(),
        'featuredAds': featuredAds.map((e) => e.toMap()).toList(),
      };

  factory AccountModel.fromJson(Map<String, dynamic> map, {bool isMarketer = false}) => AccountModel(
        id: (isMarketer ? map['marketerData'] : map['userData'])['id'],
        type: (isMarketer ? map['marketerData'] : map['userData'])['type'],
        img: (isMarketer ? map['marketerData'] : map['userData'])['img'],
        name: (isMarketer ? map['marketerData'] : map['userData'])['name'],
        followers: (isMarketer ? map['marketerData'] : map['userData'])['followers'],
        joinDate: (isMarketer ? map['marketerData'] : map['userData'])['joinDate'],
        realEstateAdvertiserNumber: (isMarketer ? map['marketerData'] : map['userData'])
            ['realEstateAdvertiserNumber'],
        facilityName: (isMarketer ? map['marketerData'] : map['userData'])['facilityName'],
        ads:
            (map['ads'] as List).map((e) => AccountAdModel.fromMap(e)).toList(),
        featuredAds: (map['featuredAds'] as List)
            .map((e) => AccountAdModel.fromMap(e))
            .toList(),
      );
}
