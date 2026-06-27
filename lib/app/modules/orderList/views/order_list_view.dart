
import 'package:eaqarat/Helper/launch_whatsapp.dart';
import 'package:eaqarat/app/modules/orderList/views/component/order_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:eaqarat/app/modules/orderList/controllers/order_list_controller.dart';

class OrderListView extends GetView<OrderListController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('الطلبات'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Obx(() => controller.isLoading
          ? Center(
              child: CircularProgressIndicator.adaptive(),
            )
          : controller.orders.isEmpty
              ? Center(
                  child: TextButton(
                    child: Text('يبدو أنه لا يوجد بيانات , حاول مرة أخري'),
                    onPressed: controller.getOrders,
                  ),
                )
              : ListView.builder(
                  itemCount: controller.orders.length,
                  itemBuilder: (_, index) {
                    final order = controller.orders[index];
                    return orderCard(
                        title: order.name,
                        subtitle: order.phone,
                        onCallClick: () => launchPhone(order.phone),
                        onWhatssAppClick: () => launchWhatsapp(order.phone));
                  },
                )),
    );
  }
}
