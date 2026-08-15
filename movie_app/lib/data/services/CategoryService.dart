import 'dart:convert';
import '../../core/services/ApiService.dart';
import '../../core/constanst/app_endpoints.dart';
import '../models/categoriesModel.dart';
class CategoryService {
  CategoryService._();
  static Future<List<CategoryModel >> getCategories() async {
    final response = await ApiClient.get(ApiEndpoints.categories);
    final data = jsonDecode(response.body)['data'];
    return data.map<CategoryModel >((e) => CategoryModel .fromJson(e)).toList();
  }
}