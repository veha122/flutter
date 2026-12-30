import 'package:carousel_slider/carousel_slider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../provider/BannerProvider.dart';
class BannerScreen extends ConsumerStatefulWidget {
  const BannerScreen({super.key});

  @override
  ConsumerState<BannerScreen> createState() => _BannerScreenState();
}
class _BannerScreenState extends ConsumerState<BannerScreen> {
  @override
  Widget build(BuildContext context) {
    final banners = ref.watch(bannerProvider);
    final current = ref.watch(bannerIndexProvider);
    const bool isLoading = true;
    return banners.when(
      loading: () => SliverPadding(
        padding: EdgeInsetsGeometry.only(left: 20, right: 20, top: 20),
        sliver: SliverToBoxAdapter(
          child: Center(
            child: Skeletonizer(
              enabled: isLoading,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 10,
                      spreadRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(.15),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: const Text(
                              "RECOMMENDED",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 10,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Icon(
                            Icons.align_vertical_bottom,
                            color: Colors.white.withOpacity(.8),
                            size: 18,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: const Text(
                              "Flutter",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Build beautiful cross-platform mobile applications.",
                        style: TextStyle(
                          // color: Colors.white.withOpacity(.10),
                          color: Colors.white,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Build beautiful cross-platform mobile applications.Build beautiful cross-platform mobile applications.",
                        style: TextStyle(
                          // color: Colors.white.withOpacity(.10),
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Icon(Icons.schedule, size: 18, color: Colors.white),
                          SizedBox(width: 6),
                          Text(
                            "8h 30m",
                            style: TextStyle(color: Colors.white, fontSize: 10),
                          ),
                          Spacer(),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.deepPurple,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              elevation: 0,
                            ),
                            onPressed: () {},
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text("Explore"),
                                SizedBox(width: 4),
                                Icon(Icons.arrow_forward_ios, size: 14),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      error: (error, stack) =>
          SliverToBoxAdapter(child: Center(child: Text(error.toString()))),
      data: (bannersList) => SliverPadding(
        padding: EdgeInsetsGeometry.only(left: 20, right: 20, top: 20),
        sliver: SliverToBoxAdapter(
          child: Stack(
            children: [
              CarouselSlider.builder(
                itemCount: bannersList.length,
                options: CarouselOptions(
                  height: 180,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 1,
                  onPageChanged: (index, reason)=>ref.read(bannerIndexProvider.notifier).changeIndex(index),
                ),
                itemBuilder: (context, index, realIndex) {
                  final item=bannersList[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 10,
                          spreadRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: CachedNetworkImage(
                        imageUrl: item.image.toString(),
                        width: double.infinity,
                        // height: 180,
                        fit: BoxFit.cover,
                        // While loading
                        // placeholder: (context, url) => Container(
                        //   color: Colors.grey.shade300,
                        //   child: const Center(
                        //     child: CircularProgressIndicator(),
                        //   ),
                        // ),
                        // If image failed
                        errorWidget: (context, url, error) => Container(
                          color: Colors.grey.shade300,
                          child: const Icon(
                            Icons.image_not_supported,
                            size: 40,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              Positioned(
                bottom: 10,
                left: 50,
                right: 50,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: bannersList.asMap().entries.map((entry) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: current == entry.key ? 12 : 8,
                      height: current == entry.key ? 12 : 8,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: current == entry.key
                            ? Colors.blue
                            : Colors.grey,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
