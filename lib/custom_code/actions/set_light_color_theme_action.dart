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

Future setLightColorThemeAction(
  String color,
  ThemeStruct theme,
  Future Function(ConfigurationStruct? value)? callback,
  ConfigurationStruct configuration,
) async {
  configuration.themes = configuration.themes.map((e) {
    if (theme.id == e.id) {
      e.lightValue = color;
    }
    return e;
  }).toList();
  callback?.call(configuration);
}
