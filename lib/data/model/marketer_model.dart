class MarketerModel {
  final int id;
  final String name;
  final String img;

  MarketerModel({required this.id, required this.name, required this.img});

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'img': img,
      };

  factory MarketerModel.fromJson(Map<String, dynamic> map) => MarketerModel(
        id: map['id'],
        name: map['name'] ?? '',
        img: map['img'] ?? '',
      );
}
