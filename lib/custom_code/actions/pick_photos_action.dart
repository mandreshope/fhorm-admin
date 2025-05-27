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

import '../../flutter_flow/upload_data.dart';
import 'package:mime_type/mime_type.dart';
import '../../components/alert_dialog_component/alert_dialog_component_widget.dart';

Future pickPhotosAction(
  BuildContext context,
  Future Function(FFUploadedFile file)? onSuccess,
  Future Function(String? message)? onError,
) async {
  bool validateFileFormatWithDialog(String filePath, BuildContext context) {
    if (allowedFormats.contains(mime(filePath))) {
      return true;
    }
    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          elevation: 0,
          insetPadding: EdgeInsets.zero,
          backgroundColor: Colors.transparent,
          alignment: AlignmentDirectional(0.0, 0.0)
              .resolve(Directionality.of(context)),
          child: GestureDetector(
            onTap: () {
              FocusScope.of(dialogContext).unfocus();
              FocusManager.instance.primaryFocus?.unfocus();
            },
            child: Container(
              width: 200.0,
              child: AlertDialogComponentWidget(
                message:
                    "Le format de l’image que vous essayez d’ajouter n’est pas compatible. Formats acceptés : PNG, JPEG, JPG",
              ),
            ),
          ),
        );
      },
    );
    return false;
  }

  final selectedMedia = await selectMedia(
    mediaSource: MediaSource.photoGallery,
    multiImage: false,
  );
  if (selectedMedia != null &&
      selectedMedia
          .every((m) => validateFileFormatWithDialog(m.storagePath, context))) {
    var selectedUploadedFiles = <FFUploadedFile>[];

    try {
      selectedUploadedFiles = selectedMedia
          .map((m) => FFUploadedFile(
                name: m.storagePath.split('/').last,
                bytes: m.bytes,
                height: m.dimensions?.height,
                width: m.dimensions?.width,
                blurHash: m.blurHash,
              ))
          .toList();
    } finally {
      onSuccess?.call(selectedUploadedFiles.first);
    }
  }
}
