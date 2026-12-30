import 'package:e_learning/provider/CategoryProvider.dart';
import 'package:e_learning/screens/Course_by_category_screen.dart';
import 'package:e_learning/widget/CategoryItem.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skeletonizer/skeletonizer.dart';
class CategoryScreen extends ConsumerWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final categories = ref.watch(categoryProvider);
    const bool isLoading = true;
    return categories.when(
      loading: () => SliverPadding(
        padding: EdgeInsetsGeometry.only(left: 20, right: 20, top: 20),
        sliver: SliverGrid.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4, // 4 columns
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1,
          ),
          itemCount: 8,
          itemBuilder: (context, index) {
            return Skeletonizer(
              enabled: isLoading,
              child:               Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 10,
                      spreadRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      "title",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
      error: (error, stack) => SliverToBoxAdapter(child: Center(child: Text(error.toString()))),
      data: (courseList) => SliverPadding(
        padding: EdgeInsetsGeometry.only(left: 20, right: 20, top: 20),
        sliver: SliverGrid.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4, // 4 columns
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1,
          ),
          itemCount: courseList.length, // 6 items
          itemBuilder: (context, index) {
            final data=courseList[index];
            return CategoryItem(
              title: data.title,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>  CourseByCategoryScreen(categoryId: data.id, title: data.title,),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
