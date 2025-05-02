// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:dio/dio.dart';
import 'dio_service.dart';

Future addEtablissementApiAction(
  EtablissementStruct? etablissement,
  FFUploadedFile? imageProfil,
  List<FFUploadedFile>? imagesGalerie,
  Future Function()? onSuccess,
  Future Function(String? message)? onError,
) async {
  try {
    var data = FormData.fromMap({
      if (imageProfil != null)
        'imageProfil': MultipartFile.fromBytes(
          imageProfil.bytes!,
          filename: imageProfil.name,
          contentType: DioMediaType('image', 'jpeg'),
        ),
      if (imagesGalerie != null && imagesGalerie.isNotEmpty)
        'imagesGalerie': imagesGalerie
            .map((image) => MultipartFile.fromBytes(
                  image.bytes!,
                  filename: image.name,
                  contentType: DioMediaType('image', 'jpeg'),
                ))
            .toList(),
      'etablissement': MultipartFile.fromString(
        jsonEncode(etablissement?.toMap()),
        contentType: DioMediaType("application", "json"),
      ),
    });
    debugPrint('data: ${jsonEncode(etablissement?.toMap())}');
    final res = await DioService.instance.uploadPost(
      '/api/v1/${FFAppConstants.etablissementEndpoint}',
      data: data,
      onSendProgress: (sent, total) {
        final progress = sent.toDouble() / total.toDouble();
        debugPrint('upload progress: $progress ($sent/$total)');
      },
    );
    if ((res.statusCode ?? 0) >= 200 && (res.statusCode ?? 0) < 300) {
      debugPrint('success');
      onSuccess?.call();
    } else {
      debugPrint('error: ${res.statusMessage}');
      onError?.call(res.statusMessage);
    }
  } catch (e) {
    debugPrint('error: $e');
    onError?.call(e.toString());
  }
}
