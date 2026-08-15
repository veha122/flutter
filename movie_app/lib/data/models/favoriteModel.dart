import 'movieModel.dart';
class FavoriteModel {
  final int id;
  final int user_id;
  final int movie_id;
  final MovieModel? movie;

  FavoriteModel({
    required this.id,
    required this.movie_id,
    required this.user_id,
    this.movie,
  });

  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    return FavoriteModel(
      id: json['id'],
      movie_id: json['movie_id'],
      user_id: json['user_id'],
      movie: json['movie'] != null
          ? MovieModel.fromJson(json['movie'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'movie_id': movie_id,
    };
  }
}