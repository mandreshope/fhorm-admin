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

Future getUtilisateursByNameApiAction(
  Future Function(UtilisateurPageStruct data)? onSuccess,
  Future Function(String? message)? onError,
  int? page,
  String? nom,
  String? prenom,
  String? nomUtilisateur,
  String? email,
) async {
  try {
    final Map<String, dynamic> params = {
      'page': page ?? 0,
      'size': 100,
      'nom': nom,
      'prenom': prenom,
      'nomUtilisateur': nomUtilisateur,
      'email': email,
    };
    // Supprimer les clés avec des valeurs null
    params.removeWhere((key, value) => value == null);

    final res = await DioService.instance.get(
      path:
          '/api/v2/${FFAppConstants.utilisateursEndpoint}/search/searchUtilisateur',
      queryParameters: params,
    );
    if ((res.statusCode ?? 0) >= 200 && (res.statusCode ?? 0) < 300) {
      final data = UtilisateurPageStruct.maybeFromMap(((res.data ?? '')));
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
