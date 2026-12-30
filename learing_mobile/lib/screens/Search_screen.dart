import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../provider/SearchProvider.dart';
import 'Course_detail_screen.dart';
class CourseSearchScreen extends ConsumerWidget {
  const CourseSearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchState = ref.watch(searchProvider);
    const bool isLoading = true;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: TextField(
          onChanged: (value) {
            ref.read(searchProvider.notifier).search(value);
          },
          decoration: const InputDecoration(
              hintText: "Search course...",
              border: UnderlineInputBorder(
                  borderSide: BorderSide.none
              )
          ),
        ),
        leading: IconButton(onPressed: ()=>Navigator.pop(context), icon: Icon(Icons.arrow_back_ios)),
      ),
      body: Padding(
        padding: const EdgeInsetsGeometry.all(10),
        child: Builder(
          builder: (context) {
            if (searchState.isLoading) {
              return Skeletonizer(
                enabled: isLoading,
                child: ListView.builder(
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Card(
                      child: ListTile(
                        leading: const Icon(Icons.play_circle),
                        title: Text('Course Title'),
                        subtitle: Text('Description'),
                      ),
                    );
                  },
                ),
              );
            }
            if (searchState.error != null) {
              return Center(child: Text(searchState.error!));
            }
            if (searchState.results.isEmpty) {
              return const Center(child: Text("No course found"));
            }
            return ListView.builder(
              itemCount: searchState.results.length,
              itemBuilder: (context, index) {
                final course = searchState.results[index];
                return InkWell(
                  onTap: ()=> Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CourseDetailScreen(id: course.id),
                    ),
                  ),
                  child: Card(
                    child: ListTile(
                      leading: const Icon(Icons.play_circle),
                      title: Text(course.title),
                      subtitle: Text(
                        course.description ?? "",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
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