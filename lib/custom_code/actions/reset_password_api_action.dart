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

import 'package:collection/collection.dart';
import 'package:dio/dio.dart';
import 'dio_service.dart';

Future resetPasswordApiAction(
  String token,
  String password,
  Future Function(String? message)? onSuccess,
  Future Function(String? message)? onError,
) async {
  try {
    final res = await DioService.instance.post(
      path: '/api/v2/auth/${FFAppConstants.resetPasswordEndpoint}',
      data: {
        "token": token,
        "newPassword": password,
      },
    );
    if ((res.statusCode ?? 0) >= 200 && (res.statusCode ?? 0) < 300) {
      debugPrint('success');
      onSuccess?.call(res.data["message"]);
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
