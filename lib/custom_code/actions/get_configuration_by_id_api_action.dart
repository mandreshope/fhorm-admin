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
import 'package:collection/collection.dart';
import '../../backend/api_requests/interceptors.dart';

Future getConfigurationByIdApiAction(
    Future Function(ConfigurationStruct data)? onSuccess,
    Future Function(String? message)? onError,
    int id) async {
  try {
    final res = await DioService.instance.get(
      path: '/api/v2/${FFAppConstants.configurationsEndpoint}/$id',
    );
    if ((res.statusCode ?? 0) >= 200 && (res.statusCode ?? 0) < 300) {
      final configs = ConfigurationStruct.maybeFromMap(((res.data ?? '')));

      // themes
      final themesRes = await DioService.instance.get(
        path: Uri.tryParse(configs?.links
                        .firstWhereOrNull((v) => v.rel == "themes")
                        ?.href ??
                    '')
                ?.path ??
            '',
      );
      if ((themesRes.statusCode ?? 0) >= 200 &&
          (themesRes.statusCode ?? 0) < 300) {
        configs?.themes =
            ThemePageStruct.maybeFromMap(((themesRes.data ?? '')))?.content;
      }

      if (configs != null) {
        debugPrint('success: $configs');
        onSuccess?.call(configs);
      } else {
        debugPrint('parse error: $configs');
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
