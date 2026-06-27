class ContractModel {
  final int id;
  final int adId;
  final String owner;


  const ContractModel({
    required this.id,
    required this.adId,
    required this.owner,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'ad_id': adId,
      'owner': owner,
    };
  }

  factory ContractModel.fromMap(Map<String, dynamic> map) {
    return ContractModel(
      id: map['id'],
      adId: map['ad_id'],
      owner: map['owner'],
    );
  }
}