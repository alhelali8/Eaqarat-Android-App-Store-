import 'package:eaqarat/data/model/order_model.dart';

class Order extends OrderModel {
  Order({int? id, required String name, required String phone})
      : super(id: id, name: name, phone: phone);

  factory Order.fromModel(OrderModel orderModel) =>
      Order(name: orderModel.name, phone: orderModel.phone, id: orderModel.id);
}
