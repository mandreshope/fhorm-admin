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

Future getThemeColorByNameSwitchAction(
  BuildContext context,
  String? name,
  Future Function(Color? value)? callback,
) async {
  if (name == null) {
    callback?.call(null);
    return null;
  }
  final res =
      FFAppState().configuration.themes.firstWhereOrNull((e) => e.nom == name);
  Color color;
  if (Theme.of(context).brightness == Brightness.dark) {
    color = fromCssColor(res?.lightValue ?? '#3D6BB2');
  } else {
    color = fromCssColor(res?.darkValue ?? '#3D6BB2');
  }
  callback?.call(color);
}
