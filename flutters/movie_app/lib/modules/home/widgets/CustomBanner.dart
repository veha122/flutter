import 'package:flutter/cupertino.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:movie_app/conrollers/SlideController.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../../../conrollers/SlideController.dart';

class CustomBanner extends StatefulWidget {
  CustomBanner({
    super.key,this.onTap,
  });
  final VoidCallback? onTap;
  @override
  State<CustomBanner> createState() => _CustomBannerState();
}

class _CustomBannerState extends State<CustomBanner> {
  final slideController=Get.find<SlideController>();
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
        child:Obx(()=>InkWell(
          onTap:widget.onTap ,
          child: Stack(
            children: [
              Container(
                height: 200,
                width: double.infinity,
                child: CarouselSlider(
                  items: slideController.slides.map((item) {
                    return Container(
                      margin: EdgeInsetsGeometry.all(10),
                      height: 200,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: CachedNetworkImage(
                          fit: BoxFit.cover,
                          width: double.infinity,
                          // imageUrl:item.image,
                          imageUrl:"http://10.0.2.2:8000/storage/images/slides/${item.image}",
                        ),
                      ),
                    );
                  }).toList(),
                  options: CarouselOptions(
                    scrollPhysics: const BouncingScrollPhysics(),
                    autoPlay: true,
                    aspectRatio: 2,
                    viewportFraction: 1,
                    onPageChanged: (index, reason) {
                      setState(() {
                        slideController.currentIndex = index;
                      });
                    },
                  ),
                ),
              ),
              Positioned(
                bottom: 20,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children:
                  slideController.slides.asMap().entries.map((entry) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          slideController.currentIndex = entry.key;
                        });
                      },
                      child: Container(
                        width: slideController.currentIndex == entry.key
                            ? 17
                            : 7,
                        height: 7.0,
                        margin: const EdgeInsets.symmetric(horizontal: 3.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: slideController.currentIndex == entry.key
                              ? Colors.red
                              : Colors.teal,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),)
    );
  }
}
