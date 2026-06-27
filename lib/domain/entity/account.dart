import 'package:eaqarat/data/model/account_model.dart';

import 'account_ad.dart';

class Account extends AccountModel {
  final List<AccountAd> adsEntity;
  final List<AccountAd> featuredAdsEntity;

  Account(
      {required int id,
      required String type,
      required String img,
      required String name,
      required int followers,
      required String joinDate,
      required String realEstateAdvertiserNumber,
      required String facilityName,
      required this.adsEntity,
      required this.featuredAdsEntity})
      : super(
            id: id,
            type: type,
            img: img,
            name: name,
            followers: followers,
            joinDate: joinDate,
            realEstateAdvertiserNumber: realEstateAdvertiserNumber,
            facilityName: facilityName,
            ads: adsEntity,
            featuredAds: featuredAdsEntity);

  factory Account.fromModel(AccountModel accountModel) => Account(
      id: accountModel.id,
      type: accountModel.type,
      img: accountModel.img,
      name: accountModel.name,
      followers: accountModel.followers,
      joinDate: accountModel.joinDate,
      realEstateAdvertiserNumber: accountModel.realEstateAdvertiserNumber,
      facilityName: accountModel.facilityName,
      adsEntity: accountModel.ads.map((e) => AccountAd.fromModel(e)).toList(),
      featuredAdsEntity:
          accountModel.featuredAds.map((e) => AccountAd.fromModel(e)).toList());

  bool get isOwnerAccount => type == 'owner';
  bool get isMarketerAccount => type == 'marketed';
}
