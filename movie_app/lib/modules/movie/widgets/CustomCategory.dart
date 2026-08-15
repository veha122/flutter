import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:movie_app/conrollers/CategoryController.dart';
import '../../../conrollers/MovieController.dart';
class CustomCategory extends StatelessWidget {
  CustomCategory({
    super.key,
  });

  final categoriesController =Get.find<CategoryController>();
  final movieController = Get.find<MovieController>();
  @override
  Widget build(BuildContext context) {
    return SliverPadding(padding: EdgeInsetsGeometry.all(10),
      sliver:SliverToBoxAdapter(
        child:Obx(() => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: categoriesController.categories.map((cat) {
              final isSelected = categoriesController.selectedCategoryId.value==cat.id;
              return GestureDetector(
                onTap: (){
                  categoriesController.selectedCategoryId.value = cat.id;
                  movieController.categoryController.selectedCategoryId.value = cat.id;
                  print(movieController.categoryController.selectedCategoryId.value);
                },
                child: Container(
                  margin: EdgeInsets.only(right: 10),
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected==true ? Colors.red : Colors.grey[900],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    cat.name,
                    style: TextStyle(
                      color: isSelected==true ? Colors.white : Colors.grey,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        )),
      ),
    );
  }
}