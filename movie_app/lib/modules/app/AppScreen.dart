import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:movie_app/modules/app/AppController.dart';
import '../../core/constanst/app_color.dart';

class AppScreen extends StatelessWidget {
  AppScreen({super.key});
  final appController = Get.find<AppController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: SafeArea(
        child: Obx(
          () => appController.screens[appController.selectIndex.value],
        ),
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          backgroundColor: AppColor.background,
          currentIndex: appController.selectIndex.value,
          onTap: (index) => appController.selectIndex.value = index,

          selectedItemColor: Colors.red, // selected
          unselectedItemColor: Colors.white, // unselected
          type: BottomNavigationBarType.fixed, // important for 4+ items

          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.window_sharp),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.movie_creation_outlined),
              label: "Movies",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              label: "Favorite",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_2_outlined),
              label: "Account",
            ),
          ],
        ),
      ),
    );
  }
}
