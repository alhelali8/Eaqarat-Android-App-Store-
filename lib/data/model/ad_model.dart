class AdModel {
  int id;
  List<String> images;
  int status;
  String type;
  String price;
  int bathroom;
  int room;
  int hall;
  String area;
  String time;
  bool isFavourite;
  final bool isFeatureAd;

  AdModel(
      {required this.id,
      required this.images,
      required this.status,
      required this.type,
      required this.price,
      required this.bathroom,
      required this.room,
      required this.hall,
      required this.area,
      required this.time,
      required this.isFavourite,
      required this.isFeatureAd});

  factory AdModel.fromJson(Map<String, dynamic> json) {

    return AdModel(
      id: json['id'],
      images: (json["img"] as List).map((e) => e['path']).toList().cast(),
      status: json['status'],
      type: json['type'],
      price: json['price'],
      bathroom: json['bathroom'] ?? 0,
      room: json['room'] ?? 0,
      hall: json['hall'] ?? 0,
      area: json['area'] ?? '',
      time: json['time'] ?? '',
      isFavourite: json['favourite'] > 0,
      isFeatureAd: json['featured_ad'] > 0,

  );
  }

  Map<String, dynamic> toJson() => {
        'id': this.id,
        'img': this.images,
        'status': this.status,
        'type': this.type,
        'price': this.price,
        'bathroom': this.bathroom,
        'room': this.room,
        'hall': this.hall,
        'area': this.area,
        'time': this.time,
        'favourite': this.isFavourite ? 1 : 0
      };
}
