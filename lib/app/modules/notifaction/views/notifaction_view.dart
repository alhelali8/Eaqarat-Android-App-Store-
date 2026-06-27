import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/app/modules/notifaction/views/componet/notification.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/notifaction_controller.dart';

class NotifactionView extends GetView<NotifactionController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text('الاشعارات'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              'assets/image/notificationsِEmpty.png' ,
              height: 250,
              width: 250,
            ),
            SizedBox(height: 20,),
            Text('لا يوجد اشعارات')
          ],
        ),
      ),
    );
  }
}

/*: Column(
          children: List.generate(
            0,
            (index) => notification(
              notificationTitle: 'عنوان الاشعار',
              notificationBody:
                  'نص السجل يكتب هنا وهذا نص تجريبي … هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق.',
              notificationTime: '02:30 PM',
              notificationDate: '02-5-2020',
            ),
          ),
        )*/
