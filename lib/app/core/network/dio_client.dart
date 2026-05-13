import 'package:assignment/app/core/const/api_const.dart';
import 'package:dio/dio.dart';
import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

class DioClient {
  late final Dio dio;

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: Duration(milliseconds: ApiConstants.connectionTimeout),
        receiveTimeout: Duration(milliseconds: ApiConstants.receiveTimeout),
        headers: {
          'Content-Type': 'application/json',
          'x-api-key': 'free_user_3Deq1DUiPeM6trDFarLn1aMEkKJ',
        },
      ),
    );

    _initializeInterceptors();
  }

  void _initializeInterceptors() {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (kDebugMode) {
            developer.log(
              'REQUEST | METHOD: ${options.method} | URL: ${options.uri} | QUERY: ${options.queryParameters}',
            );
          }
          handler.next(options);
        },
        onResponse: (response, handler) {
          if (kDebugMode) {
            developer.log('RESPONSE | STATUS: ${response.statusCode}');
          }
          handler.next(response);
        },
        onError: (error, handler) {
          if (kDebugMode) {
            developer.log(
              'ERROR | MESSAGE: ${error.message} | STATUS: ${error.response?.statusCode}',
            );
          }
          handler.next(error);
        },
      ),
    );
  }
}

String resolveDioError(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
      return 'Connection timeout. Please try again.';
    case DioExceptionType.sendTimeout:
      return 'Send timeout. Please try again.';
    case DioExceptionType.receiveTimeout:
      return 'Receive timeout. Please try again.';
    case DioExceptionType.badResponse:
      final data = error.response?.data;
      if (data is Map && data['error'] != null) {
        return data['error'].toString();
      }
      return 'Server error (${error.response?.statusCode})';
    case DioExceptionType.cancel:
      return 'Request was cancelled.';
    case DioExceptionType.connectionError:
      return 'No internet connection.';
    default:
      return 'An unexpected error occurred.';
  }
}
