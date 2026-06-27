class MapAdDetailsModel {
  MapAdDetailsModel({
    required this.id,
    required this.img,
    required this.status,
    required this.type,
    required this.price,
    required this.bathroom,
    required this.room,
    required this.hall,
    required this.area,
    required this.time,
    required this.isFavourite,
  });

  int id;
  String img;
  int status;
  String type;
  String price;
  int bathroom;
  int room;
  int hall;
  String area;
  String time;
  bool isFavourite;

  factory MapAdDetailsModel.fromJson(Map<String, dynamic> json) {
    return MapAdDetailsModel(
        id: json["id"],
        img: (json['img'] as List).isNotEmpty ? (json["img"] as List).first['path'] : '',
        status: json["status"],
        type: json["type"],
        price: json["price"],
        bathroom: json["bathroom"],
        room: json["room"],
        hall: json["hall"],
        area: json["area"],
        time: json["time"],
        isFavourite: json["favourite"] > 0,
      );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "img": img,
        "status": status,
        "type": type,
        "price": price,
        "bathroom": bathroom,
        "room": room,
        "hall": hall,
        "area": area,
        "time": time,
        "favourite": isFavourite ? 1 : 0,
      };
}
