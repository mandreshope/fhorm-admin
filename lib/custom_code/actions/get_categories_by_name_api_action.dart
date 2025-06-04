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

import 'package:dio/dio.dart';
import '../../backend/api_requests/interceptors.dart';

Future getCategoriesByNameApiAction(
    Future Function(CategorieEtablissementPageStruct data)? onSuccess,
    Future Function(String? message)? onError,
    int? page,
    String? name) async {
  try {
    final res = await DioService.instance.get(
      path:
          '/api/v2/${FFAppConstants.categoryEndpoint}/search/searchCategorieEtablissement',
      queryParameters: {
        'page': page ?? 0,
        'size': 100,
        'nomCategorie': name,
      },
    );
    if ((res.statusCode ?? 0) >= 200 && (res.statusCode ?? 0) < 300) {
      final data =
          CategorieEtablissementPageStruct.maybeFromMap(((res.data ?? '')));
      if (data != null) {
        debugPrint('success: $data');
        onSuccess?.call(data);
      } else {
        debugPrint('parse error: $data');
        onError?.call(res.statusMessage);
      }
    } else {
      debugPrint('error: ${res.statusMessage}');
      onError?.call(res.statusMessage);
    }
  } catch (e) {
    if (e is DioException) {
      debugPrint('error: ${e.response?.data["message"]}');
      onError?.call(e.response?.data["message"]);
      return;
    }
    debugPrint('error: $e');
    onError?.call(e.toString());
  }
}
