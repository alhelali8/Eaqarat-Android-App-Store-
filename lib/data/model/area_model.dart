class AreaModel {
  final int id;
  final String name;
  final double lat;
  final double long;

  AreaModel(
      {required this.id,
      required this.name,
      required this.lat,
      required this.long});

  Map<String, dynamic> toJson() => {
        'id': this.id,
        'name': this.name,
        'lat': this.lat,
        'long': this.long,
      };

  factory AreaModel.fromJson(Map<String, dynamic> map) => AreaModel(
        id: map['id'],
        name: map['name'],
        lat: double.tryParse(map['lat']) ?? 0,
        long: double.tryParse(map['long']) ?? 0,
      );
}
