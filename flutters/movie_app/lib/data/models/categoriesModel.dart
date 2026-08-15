// import 'package:movie_app/models/movieModel.dart';
//
// class CategoryModel {
//   final int id;
//   final String name;
//   final String image;
//   final List<MovieModel> movies;
//
//   CategoryModel({
//     required this.id,
//     required this.name,
//     required this.image,
//     required this.movies,
//   });
//
//   /// 🔹 Convert JSON → Object
//   factory CategoryModel.fromJson(Map<String, dynamic> json) {
//     return CategoryModel(
//       id: json['id'],
//       name: json['name'],
//       image: json['image'],
//       movies: json['movies'] != null ? (json['movies'] as List).map((e) => MovieModel.fromJson(e)).toList() : [],
//     );
//   }
//
//   /// 🔹 Convert Object → JSON
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'image': image,
//       'movies': movies.map((e) => e.toJson()).toList(),
//     };
//   }
// }

import 'movieModel.dart';

class CategoryModel {
  final int id;
  final String name;
  final String image;
  final List<MovieModel> movies;
  final DateTime createdAt;
  final DateTime updatedAt;

  CategoryModel({
    required this.id,
    required this.name,
    required this.image,
    required this.movies,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      image: json['image'] ?? '',

      // 🔥 IMPORTANT PART
      movies: json['movie'] != null
          ? (json['movie'] as List)
          .map((e) => MovieModel.fromJson(e))
          .toList()
          : [],

      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'movie': movies.map((e) => e.toJson()).toList(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}