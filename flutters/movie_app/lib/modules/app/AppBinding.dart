import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:movie_app/conrollers/CategoryController.dart';
import 'package:movie_app/conrollers/MovieController.dart';
import 'package:movie_app/conrollers/SlideController.dart';
import 'package:movie_app/modules/app/AppController.dart';
import 'package:movie_app/conrollers/FavoriteController.dart';
class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AppController>(() => AppController());
    Get.lazyPut<MovieController>(() => MovieController());
    Get.lazyPut<FavoriteController>(() => FavoriteController());
    Get.lazyPut<CategoryController>(() => CategoryController());
    Get.lazyPut<SlideController>(() => SlideController());
  }
}
