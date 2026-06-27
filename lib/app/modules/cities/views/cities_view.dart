import 'package:eaqarat/app/modules/home/controllers/home_controller.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CitiesView extends StatelessWidget {
  final _homeController = Get.find<HomeController>();

  CitiesView({Key? key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,

        elevation: 0,
        title: Text('المحافظات'),
      ),
      body: Padding(
        padding: const EdgeInsets.only(
          top: 10
        ),
        child: ListView.builder(
          itemCount: _homeController.cities.length,
          itemBuilder: (BuildContext context, int index) {
            return GestureDetector(
              onTap: () => Get.toNamed(Routes.areas,
                  arguments: _homeController.cities[index].id),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                color: Colors.grey[300],
                margin: const EdgeInsets.all(8),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                  child: Text(_homeController.cities[index].name),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
