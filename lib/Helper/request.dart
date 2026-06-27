import 'dart:convert';

import 'package:dio/dio.dart';
import 'Constants.dart';
import 'exception.dart';

class Request {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: urlApi,
  ));

  Future<dynamic> call(
      {required String path,
      required RequestMethod method,
      dynamic data,
      Map<String, dynamic>? query,
      String? token}) async {
    try {
      _dio.options.headers['X-Language'] = 'ar';
      if (token != null && !_dio.options.headers.containsKey('Authorization'))
        _dio.options.headers['Authorization'] = 'Bearer $token';

      final result = await (method == RequestMethod.GET
          ? _dio.get(path, queryParameters: query)
          : method == RequestMethod.POST
              ? _dio.post(
                  path,
                  data: data,
                )
              : method == RequestMethod.PUT
                  ? _dio.put(path, data: data)
                  : _dio.delete(path, data: data));

      if (result.statusCode == 200) {
        return result.data;
      } else {
        throw UnknownException();
      }
    } catch (e) {
      if (e is DioError && e.response?.data['message'] != null) {
        throw CustomException(e.response?.data['message']);
      } else
        throw UnknownException();
    }
  }
}

enum RequestMethod { GET, POST, PUT, DELETE }
