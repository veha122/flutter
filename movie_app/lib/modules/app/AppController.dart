import 'package:get/get.dart';
import 'package:movie_app/modules/ProfileScreen.dart';
import 'package:movie_app/modules/FavoriteScreen.dart';
import '../home/HomeScreen.dart';
import '../movie/MovieScreen.dart';
class AppController extends GetxController {
  final Rx<int> selectIndex = 0.obs;
  final screens = [
    HomeScreen(),
    MovieeScreen(),
    FavoriteScreen(),
    ProfileScreen(),
  ];
}
