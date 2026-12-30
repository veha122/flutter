import 'dart:convert';
import 'package:movie_app/core/services/ApiService.dart';
import 'package:movie_app/core/constanst/app_endpoints.dart';
import '../models/movieModel.dart';
import 'package:http/http.dart' as http;
class MovieService{
  static Future<List<MovieModel>> getMovies() async {
    final uri = Uri.parse('http://10.0.2.2:8081/api/movies');
    final response = await http.get(uri, headers: {'Accept': 'application/json'});
    final data = jsonDecode(response.body)['data'];
    return data.map<MovieModel>((e) => MovieModel.fromJson(e)).toList();
  }
}