import 'package:cached_network_image/cached_network_image.dart';
import 'package:eaqarat/app/modules/app_contract/controller/app_contract_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class AppContract extends GetView<AppContractController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('عقدي مع التطبيق'),
        elevation: 0,
      ),
      body: Obx(
        () => controller.isLoading
            ? Center(
                child: CircularProgressIndicator.adaptive(),
              )
            : controller.pdfUrl == null
                ? Center(
                    child: TextButton(
                      onPressed: controller.getMyContractWithApp,
                      child: Text('فشل جلب البيانات اضغط لاعادة المحاولة'),
                    ),
                  )
                : controller.pdfUrl != null && controller.pdfUrl!.isNotEmpty
                    ? (controller.pdfUrl!.split('/').last.split('.').last == 'pdf'
                        ? SfPdfViewer.network(controller.pdfUrl!)
                        : CachedNetworkImage(imageUrl: controller.pdfUrl!))
                    : Center(
          child: Text('لا يوجد عقود'),
        ),
      ),
    );
  }
}
