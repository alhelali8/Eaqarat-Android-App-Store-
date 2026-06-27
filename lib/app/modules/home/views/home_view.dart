import 'package:eaqarat/app/modules/cities/views/cities_view.dart';
import 'package:eaqarat/app/modules/home/views/component/addProperty.dart';
import 'package:eaqarat/app/modules/home/views/component/services.dart';
import 'package:eaqarat/app/modules/home/views/map_view.dart';
import 'package:eaqarat/app/modules/home/views/marketers_view.dart';
import 'package:eaqarat/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:eaqarat/app/modules/home/controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return SafeArea(
        bottom: false,
        child: Scaffold(
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: 0,
            showSelectedLabels: true,
            selectedItemColor: Color(0xff1DA1F2),
            selectedFontSize: 14,
            unselectedFontSize: 14,
            elevation: 12,
            selectedLabelStyle: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
            unselectedLabelStyle: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
            type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(
                icon: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: SvgPicture.asset(
                        'assets/image/menu/01.svg',
                        color: Colors.white,
                      )),
                ),
                label: 'حسابي',
              ),
              BottomNavigationBarItem(
                icon: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    backgroundColor: Colors.grey,
                    child: SvgPicture.asset(
                      'assets/image/menu/02.svg',
                      color: Colors.white,
                    ),
                  ),
                ),
                label: 'اضافة',
              ),
              BottomNavigationBarItem(
                icon: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    backgroundColor: Colors.blue,
                    child: SvgPicture.asset(
                      'assets/image/menu/03.svg',
                      color: Colors.white,
                    ),
                  ),
                ),
                label: 'المناطق',
              ),
              BottomNavigationBarItem(
                icon: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    backgroundColor: Colors.grey,
                    child: SvgPicture.asset(
                      'assets/image/menu/04.svg',
                      color: Colors.white,
                    ),
                  ),
                ),
                label: 'المسوقين',
              ),
              BottomNavigationBarItem(
                icon: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    backgroundColor: Colors.blue,
                    child: SvgPicture.asset(
                      'assets/image/menu/05.svg',
                      color: Colors.white,
                    ),
                  ),
                ),
                label: 'الخدمات',
              ),
            ],
            onTap: (value) {
              switch (value) {
                case 0:
                  if (controller.userData != null) {
                    if (controller.userData?.type == 'marketed') {
                      Get.toNamed(
                        Routes.marketerProfile,
                        arguments: controller.userData!.id,
                      );
                    } else {
                      Get.toNamed(Routes.ACCOUNT);
                    }
                  }
                  else{
                    Get.toNamed(Routes.LOGIN);
                  }
                  break;
                case 1:
                  if (controller.userData != null) {
                    if (controller.userData?.type == 'owner' ||
                        controller.userData?.type == 'marketed') {
                      addProperty(controller.userData);
                    } else {
                      controller.showActiveAccountDialog();
                    }
                  } else {
                    Get.toNamed(Routes.LOGIN);
                  }
                  break;
                case 2:
                  Get.toNamed(Routes.cities);
                  break;
                case 3:
                  Get.to(MarketersView());
                  break;
                case 4:
                  services();
                  break;
              }
            },
          ),
          body: MapView(controller),
        ),
      );
    });
  }
}
