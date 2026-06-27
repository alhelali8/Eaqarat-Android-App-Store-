import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:eaqarat/domain/entity/contract.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:eaqarat/app/modules/owners_contracts/controller/owners_contract_controller.dart';

class OwnersContractsView extends GetView<OwnersContractsController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('العقود الموقعة مع الملاك'),
        elevation: 0,
      ),
      body: Obx(
        () => controller.isLoading
            ? Center(
                child: CircularProgressIndicator.adaptive(),
              )
            : controller.contracts.isEmpty
                ? Center(
                    child: TextButton(
                      onPressed: controller.getOwnersContracts,
                      child: Text('لا يوجد عقود'),
                    ),
                  )

                    : ListView.builder(
                        itemCount: controller.contracts.length,
                        itemBuilder: (_, index) => _buildContractCard(
                          controller.contracts[index],
                        ),
                      )

      ),
    );
  }

  Widget _buildContractCard(Contract contract) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.all(8.0),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
        child: Column(
          children: [
            Row(
              children: [
                Text('رقم الاعلان', style: Get.textTheme.caption),
                SizedBox(
                  width: 30,
                ),
                Text('#${contract.id}'),
              ],
            ),
            Row(
              children: [
                Text('اسم المالك', style: Get.textTheme.caption),
                SizedBox(
                  width: 30,
                ),
                Text(contract.owner),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                MaterialButton(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  textColor: Colors.white,
                  onPressed: () =>
                      Get.toNamed(Routes.PROPERTY_VIEW, arguments: contract.id),
                  color: Get.theme.primaryColor,
                  child: Text('تفاصيل الاعلان'),
                ),
                SizedBox(
                  width: 10,
                ),
                MaterialButton(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  textColor: Colors.white,
                  onPressed: () =>
                      controller.getContractAndNavToView(contract.id),
                  color: Color(0xffCE9528),
                  child: Text('فتح العقد'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
