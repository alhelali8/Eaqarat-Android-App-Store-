import 'package:eaqarat/data/model/contract_model.dart';

class Contract extends ContractModel {
  Contract({required int id, required int adId, required String owner})
      : super(id: id, adId: adId, owner: owner);

  factory Contract.fromModel(ContractModel contractModel) => Contract(
      id: contractModel.id,
      adId: contractModel.adId,
      owner: contractModel.owner);
}
