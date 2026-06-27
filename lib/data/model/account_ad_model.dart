class AccountAdModel {
  final int id;
  final String img;
  final String type;
  final int price;
  int status;

  AccountAdModel(
      {required this.id,
      required this.img,
      required this.type,
      required this.price,
      required this.status});

  Map<String, dynamic> toMap() => {
        'id': id,
        'img': img,
        'type': type,
        'price': price,
        'status': status,
      };

  factory AccountAdModel.fromMap(Map<String, dynamic> map) => AccountAdModel(
        id: map['id'],
        img: (map['img'] as List).first['path'],
        type: map['type'],
        price: int.tryParse(map['price']) ?? 0,
        status: map['status'],
      );
}
