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

Future getUserByIdApiAction(Future Function(UtilisateurStruct data)? onSuccess,
    Future Function(String? message)? onError, int id) async {
  try {
    final res = await DioService.instance.get(
      path: '/api/v2/${FFAppConstants.utilisateursEndpoint}/$id',
    );
    if ((res.statusCode ?? 0) >= 200 && (res.statusCode ?? 0) < 300) {
      final user = UtilisateurStruct.maybeFromMap(((res.data ?? '')));

      // role
      final roleRes = await DioService.instance.get(
        path: Uri.tryParse(user?.links
                        .firstWhereOrNull((v) => v.rel == "role")
                        ?.href ??
                    '')
                ?.path ??
            '',
      );
      if ((roleRes.statusCode ?? 0) >= 200 && (roleRes.statusCode ?? 0) < 300) {
        user?.role = RoleStruct.maybeFromMap(((roleRes.data ?? '')));
      }

      if (user != null) {
        debugPrint('success: $user');
        onSuccess?.call(user);
      } else {
        debugPrint('parse error: $user');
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
