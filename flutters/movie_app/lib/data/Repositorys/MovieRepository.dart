import '../models/categoriesModel.dart';
import '../models/favoriteModel.dart';
import '../models/movieModel.dart';
import '../models/slideModel.dart';

abstract class MovieRepository{

  Future<List<MovieModel>> getMovies();

  Future<List<SlideModel>> getSlides();

  Future<List<CategoryModel>> getCategories();

  Future<List<FavoriteModel>> getFavorites();

  Future<void> removeFavorite(int movieId);

  Future<void> addFavorite(int movieId);

}