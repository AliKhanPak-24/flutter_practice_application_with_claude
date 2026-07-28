import 'dart:convert';
import 'package:dio/dio.dart';
import '../../core/utils/app_logs.dart';
import 'app_interceptors.dart';

// Base HTTP client shared by every feature's Repository.
class ApiClient {
  ApiClient({required this.baseUrl}) {
    httpClient = Dio(BaseOptions(baseUrl: baseUrl));
    httpClient.interceptors.add(AppInterceptors());
  }

  final String baseUrl;
  late final Dio httpClient;

  Future<dynamic> get(String endPoint, {Map<String, dynamic>? queryParameters}) async {
    try {
      App.log('GET $baseUrl$endPoint');
      final response = await httpClient.get(endPoint, queryParameters: queryParameters);
      App.log('GET $endPoint response: ${jsonEncode(response.data)}');
      return response.data;
    } on DioException catch (e) {
      App.log('GET $endPoint failed: $e', isError: true);
      rethrow;
    }
  }

  Future<dynamic> post(String endPoint, {Map<String, dynamic>? body}) async {
    try {
      App.log('POST $baseUrl$endPoint body: ${jsonEncode(body)}');
      final response = await httpClient.post(endPoint, data: body);
      App.log('POST $endPoint response: ${jsonEncode(response.data)}');
      return response.data;
    } on DioException catch (e) {
      App.log('POST $endPoint failed: $e', isError: true);
      rethrow;
    }
  }

  void close() {
    httpClient.close(force: true);
    App.log('Http client closed');
  }
}
