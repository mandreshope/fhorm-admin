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
import 'dio_service.dart';

Future updateConfigurationAndThemeApiAction(
    ConfigurationStruct? config,
    FFUploadedFile? imageProfil,
    Future Function()? onSuccess,
    Future Function(String? message)? onError,
    List<FFUploadedFile>? imagesBienvenue) async {
  try {
    debugPrint(
        "===========> imageProfil ${imageProfil?.name} ${imageProfil?.bytes?.length}");
    debugPrint("===========> config theme ${config?.themes}");
    debugPrint("===========> imagesBienvenue ${imagesBienvenue}");
    var data = FormData.fromMap({
      if (imageProfil != null)
        if (imageProfil.name != null)
          'logo': MultipartFile.fromBytes(
            imageProfil.bytes!,
            filename: imageProfil.name,
            contentType: DioMediaType('image', 'jpeg'),
          ),
      if (imagesBienvenue != null && imagesBienvenue.isNotEmpty)
        'imagesBienvenue': imagesBienvenue
            .map((image) => MultipartFile.fromBytes(
                  image.bytes!,
                  filename: image.name ?? 'fileName',
                  contentType: DioMediaType('image', 'jpeg'),
                ))
            .toList(),
      'configuration': MultipartFile.fromString(
        jsonEncode(config?.toMap()),
        contentType: DioMediaType("application", "json"),
      ),
    });
    debugPrint('data: ${jsonEncode(config?.toMap())}');
    final res = await DioService.instance.uploadPost(
      '/api/v1/${FFAppConstants.configurationsEndpoint}',
      data: data,
      onSendProgress: (sent, total) {
        final progress = sent.toDouble() / total.toDouble();
        debugPrint('upload progress: $progress ($sent/$total)');
      },
    );
    await Future.wait(
      config?.themes.map((theme) {
            return DioService.instance.patch(
              path: '/api/v2/${FFAppConstants.themesEndpoint}/${theme.id}',
              data: theme.toMap(),
            );
          }).toList() ??
          [],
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
