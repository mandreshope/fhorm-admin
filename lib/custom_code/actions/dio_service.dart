// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '/backend/api_requests/api_interceptor.dart';
import 'package:dio/dio.dart';
import 'dart:async';

class DioService extends FFApiInterceptor {
  DioService._() {
    _options = BaseOptions(
      baseUrl: FFAppConstants.baseUrl,
      connectTimeout: const Duration(seconds: 45),
      receiveTimeout: const Duration(seconds: 45),
    );

    _dio = Dio(_options);

    //check bad certificate
    // ignore: deprecated_member_use
    // (_dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate = (
    //   HttpClient client,
    // ) {
    //   client.badCertificateCallback =
    //       (X509Certificate cert, String host, int port) => true;
    //   return client;
    // };

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = FFAppState().token;
          if (token != null && token.isNotEmpty) {
            options.headers.addAll({
              "Authorization": "Bearer $token",
              "Access-Control-Allow-Credentials": true
            });
            print('Authorization ${options.headers["Authorization"]}');
            print('REQUEST[${options.method}] => PATH: ${options.uri}');
            print(
              'REQUEST[${options.method}] => QUERY PARAMS: ${options.queryParameters}',
            );
          }
          // Do something before request is sent
          return handler.next(options); //continue
          // If you want to resolve the request with some custom data，
          // you can resolve a `Response` object eg: `handler.resolve(response)`.
          // If you want to reject the request with a error message,
          // you can reject a `DioError` object eg: `handler.reject(dioError)`
        },
        onResponse: (response, handler) {
          print(
            'RESPONSE[${response.statusCode}] => DATA: ${jsonEncode(response.data)}',
          );
          // Do something with response data
          return handler.next(response); // continue
          // If you want to reject the request with a error message,
          // you can reject a `DioError` object eg: `handler.reject(dioError)`
        },
        onError: (DioException e, handler) async {
          print(
            'ERROR[$e] => PATH: ${e.requestOptions.baseUrl}${e.requestOptions.path}',
          );

          if (e.response?.statusCode == 401 || e.response?.statusCode == 400) {
            print("Token expired or Unauthorized !!!");
            FFAppState().token = '';
          }

          // Handling global errors (401 Unauthorized)
          // if (e.response?.statusCode == 401) {
          //   final refreshToken = await tokenProvider.getRefreshToken();
          //   debugPrint("Token expired !!!");
          //   try {
          //     final response = await _dio.post(
          //       AuthEndPoint.refreshToken,
          //       data: {"refresh_token": refreshToken},
          //     );

          //     final newAccessToken = response.data["accessToken"];
          //     final newRefreshToken = response.data["refreshToken"];
          //     await tokenProvider.setToken(newAccessToken);
          //     await tokenProvider.setRefreshToken(newRefreshToken);

          //     // Réessayer la requête initiale avec le nouveau token
          //     e.requestOptions.headers["Authorization"] =
          //         "Bearer $newAccessToken";
          //     final retryResponse = await _dio.fetch(e.requestOptions);
          //     return handler.resolve(retryResponse);
          //   } catch (e) {
          //     // Échec du refresh, l'utilisateur doit se reconnecter
          //     await tokenProvider.deleteToken();
          //   }
          // }

          // Do something with response error
          return handler.next(e); //continue
          // If you want to resolve the request with some custom data，
          // you can resolve a `Response` object eg: `handler.resolve(response)`.
        },
      ),
    );
  }
  late Dio _dio;
  late BaseOptions _options;

  static DioService? _instance;
  static DioService get instance => _instance ??= DioService._();

  Future<Response<dynamic>> post({
    required String path,
    Map<String, dynamic>? data,
    bool isFormData = false,
  }) async {
    late Response<dynamic> response;
    if (await checkInternetConnexionAction()) {
      try {
        response = await _dio.post(
          path,
          data: data != null
              ? (isFormData ? FormData.fromMap(data) : data)
              : null,
        );
      } catch (error) {
        _exception(error);
      }
    } else {
      throw Exception("Vous n'êtes pas connecté à Internet");
    }

    return response;
  }

  Future<Response<dynamic>> get({
    required String path,
    Map<String, dynamic>? queryParameters,
  }) async {
    late Response response;
    if (await checkInternetConnexionAction()) {
      try {
        response = await _dio.get(path,
            queryParameters: queryParameters, options: Options(method: 'GET'));
      } catch (error) {
        _exception(error);
      }
    } else {
      throw Exception("Vous n'êtes pas connecté à Internet");
    }

    return response;
  }

  Future<Response<dynamic>> patch({
    required String path,
    Map<String, dynamic>? data,
    Options? options,
    bool isFormData = false,
  }) async {
    late Response response;
    if (await checkInternetConnexionAction()) {
      try {
        response = await _dio.patch(
          path,
          data: data != null
              ? (isFormData ? FormData.fromMap(data) : data)
              : null,
          options: options,
        );
      } catch (error) {
        _exception(error);
      }
    } else {
      throw Exception("Vous n'êtes pas connecté à Internet");
    }

    return response;
  }

  Future<Response<dynamic>> put({
    required String path,
    Map<String, dynamic>? data,
    Options? options,
    bool isFormData = false,
  }) async {
    late Response response;
    if (await checkInternetConnexionAction()) {
      try {
        response = await _dio.put(
          path,
          data: data != null
              ? (isFormData ? FormData.fromMap(data) : data)
              : null,
          options: options,
        );
      } catch (error) {
        _exception(error);
      }
    } else {
      throw Exception("Vous n'êtes pas connecté à Internet");
    }

    return response;
  }

  Future<Response<dynamic>> delete({
    required String path,
    Map<String, dynamic>? queryParameters,
    Options? options,
    bool isFormData = false,
  }) async {
    late Response response;
    if (await checkInternetConnexionAction()) {
      try {
        response = await _dio.delete(
          path,
          options: options,
          queryParameters: queryParameters,
        );
      } catch (error) {
        _exception(error);
      }
    } else {
      throw Exception("Vous n'êtes pas connecté à Internet");
    }

    return response;
  }

  void _exception(error) {
    if (error is DioException) {
      throw error;
    }
    if (error is TimeoutException) {
      throw Exception("Le delai de réponse est écoulé");
    }
  }

  Future<Response<dynamic>> download(
    String urlPath,
    savePath, {
    ProgressCallback? onReceiveProgress,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
    bool deleteOnError = true,
    String lengthHeader = Headers.contentLengthHeader,
    data,
    options,
  }) async {
    late Response response;
    try {
      response = await _dio.download(
        urlPath,
        savePath,
        onReceiveProgress: onReceiveProgress,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
        deleteOnError: deleteOnError,
        lengthHeader: lengthHeader,
        data: data,
        options: options,
      );
    } catch (error) {
      _exception(error);
    }
    return response;
  }

  Future<Response<dynamic>> uploadPatch(
    String endPoint, {
    ProgressCallback? onSendProgress,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
    bool deleteOnError = true,
    String lengthHeader = Headers.contentLengthHeader,
    data,
    options,
  }) async {
    late Response response;
    try {
      response = await _dio.request(
        endPoint,
        onSendProgress: onSendProgress,
        data: data,
        options: Options(
          method: 'PATCH', // or 'PUT'
        ),
      );
    } catch (error) {
      _exception(error);
    }
    return response;
  }

  Future<Response<dynamic>> uploadPost(
    String endPoint, {
    ProgressCallback? onSendProgress,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
    bool deleteOnError = true,
    String lengthHeader = Headers.contentLengthHeader,
    data,
    options,
  }) async {
    late Response response;
    try {
      response = await _dio.post(
        endPoint,
        onSendProgress: onSendProgress,
        data: data,
      );
    } catch (error) {
      _exception(error);
    }
    return response;
  }
}
