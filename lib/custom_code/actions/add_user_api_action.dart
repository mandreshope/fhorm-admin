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

Future addUserApiAction(
  UtilisateurStruct? user,
  Future Function()? onSuccess,
  Future Function(String? message)? onError,
  RolePageStruct? rolesState,
) async {
  try {
    final role =
        rolesState?.content.firstWhereOrNull((s) => s.id == user?.role.id);
    user?.role = RoleStruct(id: role?.id, nom: role?.nom);
    debugPrint('data: ${jsonEncode(user?.toMap())}');
    final res = await DioService.instance.post(
      path: '/api/v1/${FFAppConstants.utilisateursEndpoint}',
      data: user?.toMap(),
    );
    if ((res.statusCode ?? 0) >= 200 && (res.statusCode ?? 0) < 300) {
      debugPrint('success');
      onSuccess?.call();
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
