import 'package:dio/dio.dart';

abstract class ApiHelper {
  static Dio? _dio;

  static Future<void> initDio() async {
    _dio = Dio(
      BaseOptions(
        baseUrl: "https://www.themealdb.com/api/json/v1/1/",
        receiveDataWhenStatusError: true,
      ),
    );

    //Add this so you can see your logs, to test the api response
    _dio!.interceptors.add(LogInterceptor(
      request: true,
      requestHeader: false,
      requestBody: false,
      responseHeader: false,
      responseBody: true,
      error: true,
    ));
  }

  static Future<Response<dynamic>> getAllData({
    required String endPoint,
    Map<String, dynamic>? query,
  }) async {
    return await _dio!.get(endPoint, queryParameters: query);
  }
}
