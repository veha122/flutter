import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:movie_app/conrollers/CategoryController.dart';
import 'package:movie_app/conrollers/SlideController.dart';
import 'package:movie_app/modules/MovieDetailScreen.dart';
import 'package:movie_app/conrollers/FavoriteController.dart';
import 'package:movie_app/modules/home/widgets/CustomBanner.dart';
import 'package:movie_app/modules/home/widgets/CustomSearch.dart';
import 'package:movie_app/modules/widgets/CustomMovie.dart';
import '../../conrollers/MovieController.dart';
import '../SearchScreen.dart';
import '../movie/MovieScreen.dart';
import 'widgets/CustomAppbar.dart';
import 'package:cached_network_image/cached_network_image.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final radius = BorderRadius.circular(16);
  final slideController = Get.find<SlideController>();
  final categoriesController = Get.find<CategoryController>();
  final movieController = Get.find<MovieController>();
  final favoriteController=Get.find<FavoriteController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: CustomScrollView(
        slivers: [
          ///appbar
          CustomAppbar(),

          ///search
          CustomSearch(onTap: () => Get.to(SearchScreen())),

          ///banner
          CustomBanner(),

          ///Now Playing
          SliverPadding(
            padding: EdgeInsetsGeometry.only(left: 10, right: 10),
            sliver: Obx(
              () => SliverList.builder(
                itemCount: categoriesController.categories.length,
                itemBuilder: (context, index) {
                  final item = categoriesController.categories[index];
                  return Container(
                    // margin: EdgeInsets.only(bottom: 14),
                    // padding: EdgeInsets.all(10),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 10, bottom: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                item.name,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              GestureDetector(
                                onTap: () => Get.to(MovieeScreen()),
                                child: const Text(
                                  "See all",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 200,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: item.movies.length,
                            itemBuilder: (context, index) {
                              final movie = item.movies[index];
                              return SizedBox(
                                width: 150,
                                child: Container(
                                  margin: const EdgeInsets.only(right: 10),
                                  child: CustomMovie(movie: movie,onTap: ()=>Get.to(MovieDetailScreen(movie: movie,controller: favoriteController)),favoriteController: favoriteController),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
