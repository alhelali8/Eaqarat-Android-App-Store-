class MapAdItemModel {
  MapAdItemModel(
      {required this.id,
      required this.images,
      required this.status,
      required this.type,
      required this.price,
      required this.lat,
      required this.long,
      required this.isFeaturedAd,
      required this.isFavorite,});

  int id;
  List<String> images;
  int status;
  String type;
  String price;
  double lat;
  double long;
  bool isFeaturedAd;
  bool isFavorite;

  factory MapAdItemModel.fromJson(Map<String, dynamic> json) => MapAdItemModel(
        id: json["id"],
        images: (json["img"] as List).map((e) => e['path']).toList().cast(),
        status: json["status"],
        type: json["type"],
        price: json["price"],
        lat: double.tryParse(json["lat"]) ?? 0,
        long: double.tryParse(json["long"]) ?? 0,
    isFeaturedAd: json["featured_ad"] > 0,
        isFavorite: json["favourite"] > 0,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "img": images,
        "status": status,
        "type": type,
        "price": price,
        "lat": lat,
        "long": long,
        "featured_ad": isFeaturedAd ? 1 : 0,
        "favourite": isFavorite ? 1 : 0,
      };
}
