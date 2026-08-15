import 'package:flutter/cupertino.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import 'package:movie_app/conrollers/MovieController.dart';
import 'package:movie_app/conrollers/FavoriteController.dart';
import '../../widgets/CustomMovie.dart';
import '../../MovieDetailScreen.dart';

class Movie extends StatelessWidget {
  Movie({super.key, t});
  final controller = Get.find<MovieController>();
  final favoriteController = Get.find<FavoriteController>();
  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsetsGeometry.all(10),
      sliver: Obx(() {
        if (controller.movieFilter.isEmpty) {
          return const SliverToBoxAdapter(
            child: Center(child: Text("No favorites yet")),
          );
        } else {
          return SliverGrid.builder(
            itemCount: controller.movieFilter.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.58,
            ),
            itemBuilder: (context, index) {
              final movie = controller.movieFilter[index];
              return CustomMovie(
                movie: movie,
                onTap: () => Get.to(
                  MovieDetailScreen(
                    movie: movie,
                    controller: favoriteController,
                  ),
                ),
                favoriteController: favoriteController,
              );
            },
          );
        }
      }),
    );
  }
}
