import 'dart:convert';
import 'package:movie_app/data/Repositorys/MovieRepository.dart';
import 'package:movie_app/data/models/categoriesModel.dart';
import 'package:movie_app/data/models/favoriteModel.dart';
import 'package:movie_app/data/models/slideModel.dart';
import '../../core/services/ApiService.dart';
import '../../core/constanst/app_endpoints.dart';
import '../models/movieModel.dart';

class HomeService implements MovieRepository{
  @override
  Future<List<MovieModel>> getMovies()async {
    final response = await ApiClient.get(ApiEndpoints.movies);
    final data = jsonDecode(response.body)['data'];
    return data.map<MovieModel>((e) => MovieModel.fromJson(e)).toList();
  }

  @override
  Future<List<SlideModel>> getSlides()async {
    final response = await ApiClient.get(ApiEndpoints.slides);
    final data = jsonDecode(response.body)['data'];
    return data.map<SlideModel>((e) => SlideModel.fromJson(e)).toList();
  }

  @override
  Future<List<CategoryModel>> getCategories()async {
    final response = await ApiClient.get(ApiEndpoints.categories);
    final data = jsonDecode(response.body)['data'];
    return data.map<SlideModel>((e) => SlideModel.fromJson(e)).toList();
  }

  @override
  Future<List<FavoriteModel>> getFavorites()async{
    final response = await ApiClient.get(ApiEndpoints.favorites);
    final data = jsonDecode(response.body)['data'];
    return data.map<SlideModel>((e) => SlideModel.fromJson(e)).toList();
  }

  @override
  Future<void> addFavorite(int movieId)async {
    await ApiClient.post(ApiEndpoints.favorites, {"movie_id": movieId});
  }

  @override
  Future<void> removeFavorite(int movieId)async {
    await ApiClient.delete("${ApiEndpoints.favorites}/$movieId");
  }
}