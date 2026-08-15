import 'dart:convert';
import 'package:movie_app/data/models/slideModel.dart';

import '../../core/services/ApiService.dart';
import '../../core/constanst/app_endpoints.dart';
class SlideService {
  static Future<List<SlideModel>> getSlides() async {
    final response = await ApiClient.get(ApiEndpoints.slides);
    final data = jsonDecode(response.body)['data'];
    return data.map<SlideModel>((e) => SlideModel.fromJson(e)).toList();
  }
}