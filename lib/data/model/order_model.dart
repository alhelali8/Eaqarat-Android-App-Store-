class OrderModel {
  final int? id;
  final String name;
  final String phone;

  OrderModel({this.id, required this.name, required this.phone});

  Map<String, dynamic> toJson() => {
        'name': name,
        'phone': phone,
      };

  factory OrderModel.fromMap(Map<String, dynamic> map) => OrderModel(
        id: map['id'],
        name: map['name'],
        phone: map['phone'],
      );
}
