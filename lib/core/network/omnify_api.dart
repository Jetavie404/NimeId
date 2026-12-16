import 'package:dio/dio.dart';
import '../config/app_config.dart';

class OmnifyApi {
  OmnifyApi({Dio? dio}) : _dio = dio ?? Dio(BaseOptions(
    baseUrl: AppConfig.apiBaseUrl,
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 25),
    headers: {
      'Accept': 'application/json',
      if (AppConfig.appId.isNotEmpty) 'X-App-Id': AppConfig.appId,
    },
  ));

  final Dio _dio;
  Future<dynamic> get(String path, {Map<String, dynamic>? query}) async =>
      (await _dio.get(path, queryParameters: query)).data;

  Future<dynamic> latest({int page = 1}) =>
      get('/anime/latest', query: {'page': page});
  Future<dynamic> popular({int page = 1}) =>
      get('/anime/popular', query: {'page': page});
  Future<dynamic> ongoing({int page = 1}) =>
      get('/anime/ongoing', query: {'page': page});
  Future<dynamic> completed({int page = 1}) =>
      get('/anime/completed', query: {'page': page});
  Future<dynamic> movies({int page = 1}) =>
      get('/anime/movies', query: {'page': page});
  Future<dynamic> donghua({int page = 1}) =>
      get('/anime/donghua', query: {'page': page});
  Future<dynamic> schedule() => get('/anime/schedule');
  Future<dynamic> search(String keyword) =>
      get('/anime/search', query: {'q': keyword});
  Future<dynamic> detail(String id) =>
      get('/anime/detail', query: {'id': id});
  Future<dynamic> episode(String id) =>
      get('/anime/episode', query: {'id': id});
  Future<dynamic> recommendations(String id) =>
      get('/anime/recommendations', query: {'id': id});
}
