class CurrentAuctionModel {
  final int id;
  final int adId;
  final int minPrice;
  final String stateDate;
  final String endDate;
  final int status;
  final String type;
  final List<String> images;
  final List<CurrentAuctionModelDetailsModel> details;

  const CurrentAuctionModel({
    required this.id,
    required this.adId,
    required this.minPrice,
    required this.stateDate,
    required this.endDate,
    required this.type,
    required this.status,
    required this.images,
    required this.details,
  });

  factory CurrentAuctionModel.fromMap(Map<String, dynamic> map) {
    return CurrentAuctionModel(
      id: map['auction_id'],
      adId: map['ad_id'],
      minPrice: map['min_price'],
      stateDate: map['start_date'],
      endDate: map['end_date'],
      status: map['status'],
      type: map['type'],
      images: (map['image'] as List).map((e) => e['path']).toList().cast(),
      details: (map['details'] as List)
          .map((e) => CurrentAuctionModelDetailsModel.fromMap(e))
          .toList(),
    );
  }
}

class CurrentAuctionModelDetailsModel {
  final int userId;
  final String userName;
  final double price;

  const CurrentAuctionModelDetailsModel({
    required this.userId,
    required this.userName,
    required this.price,
  });

  factory CurrentAuctionModelDetailsModel.fromMap(Map<String, dynamic> map) {
    return CurrentAuctionModelDetailsModel(
      userId: map['user_id'],
      userName: map['user_name'],
      price: double.tryParse(map['user_price'].toString()) ?? 0,
    );
  }
}
