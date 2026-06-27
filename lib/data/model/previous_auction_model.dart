class PreviousAuctionModel {
  final int id;
  final int adId;
  final int minPrice;
  final String stateDate;
  final String endDate;
  final String type;
  final List<String> images;
  final String userName;
  final int userPrice;

  const PreviousAuctionModel({
    required this.id,
    required this.adId,
    required this.minPrice,
    required this.stateDate,
    required this.endDate,
    required this.type,
    required this.images,
    required this.userName,
    required this.userPrice,
  });

  factory PreviousAuctionModel.fromMap(Map<String, dynamic> map) {
    return PreviousAuctionModel(
      id: map['auction_id'],
      adId: map['ad_id'],
      minPrice: map['min_price'],
      stateDate: map['start_date'],
      endDate: map['end_date'],
      type: map['type'],
      images: (map['image'] as List).map((e) => e['path']).toList().cast(),
      userName: map['user_name'],
      userPrice: map['user_price'],
    );
  }
}
