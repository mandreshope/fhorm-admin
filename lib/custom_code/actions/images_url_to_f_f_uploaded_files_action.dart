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

import 'package:http/http.dart' as http;

Future imagesUrlToFFUploadedFilesAction(
  String? imageUrl,
  Future Function(List<FFUploadedFile> files)? onSuccess,
) async {
  if (imageUrl == null || imageUrl.isEmpty) return;

  List<dynamic> decodeList = jsonDecode(imageUrl);
  List<String> imagesUrl = decodeList.map((item) => item.toString()).toList();

  List<FFUploadedFile> uploadedFiles = [];

  await Future.wait(imagesUrl
      .map((url) async => imageUrlToFFUploadedFileAction(url, (f) async {
            uploadedFiles.add(f);
          })));

  onSuccess?.call(uploadedFiles);
}
