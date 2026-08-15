import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:movie_app/data/models/categoriesModel.dart';
import 'package:movie_app/data/models/movieModel.dart';
import 'package:movie_app/data/models/slideModel.dart';
import 'package:movie_app/data/services/HomeService.dart';

class HomeController extends GetxController {
  final service = HomeService();
  var isLoading = true.obs;
  var selectedCategory = "Now Playing".obs;
  final categories = [
    "Now Playing",
    "Coming Soon",
    "Top Rated",
    "Now Playing",
    "Coming Soon",
    "Top Rated",
  ];
  var movies = <MovieModel>[].obs;
  var slides = <SlideModel>[].obs;
  var categorys = <CategoryModel>[].obs;
  @override
  void onInit() {
    fetchAllData();
    super.onInit();
  }

  void fetchAllData() async {
    try {
      isLoading.value = true;
      await Future.wait([fetchMovies(), fetchSlides(), fetchCategorys()]);
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchMovies() async {
    movies.value = await service.getMovies();
  }

  Future<void> fetchSlides() async {
    slides.value = await service.getSlides();
  }

  Future<void> fetchCategorys() async {
    categorys.value = await service.getCategories();
  }
}
