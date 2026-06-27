import 'package:eaqarat/data/model/account_ad_model.dart';

class AccountAd extends AccountAdModel {
  AccountAd(
      {required int id,
      required String img,
      required String type,
      required int price,
      required int status})
      : super(id: id, img: img, type: type, price: price, status: status);

  factory AccountAd.fromModel(AccountAdModel accountAdModel) => AccountAd(
      id: accountAdModel.id,
      img: accountAdModel.img,
      type: accountAdModel.type,
      price: accountAdModel.price,
      status: accountAdModel.status);
}
