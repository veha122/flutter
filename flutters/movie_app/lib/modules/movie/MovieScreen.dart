import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:movie_app/conrollers/MovieController.dart';
import 'package:movie_app/modules/home/widgets/CustomAppbar.dart';
import 'package:movie_app/modules/movie/widgets/CustomCategory.dart';
import 'package:movie_app/modules/movie/widgets/Movie.dart';
class MovieeScreen extends StatelessWidget {
  MovieeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: CustomScrollView(
        slivers: [
          CustomAppbar(),
          // CustomCategory(),
          CustomCategory(),
          //movie list
          Movie(),
        ],
      ),
    );
  }
}


