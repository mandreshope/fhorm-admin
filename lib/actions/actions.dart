import '/backend/api_requests/api_manager.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';

Future refreshAppColor(BuildContext context) async {
  await Future.wait([
    Future(() async {
      await actions.getThemeColorByNameAction(
        context,
        FFAppConstants.primaryColor,
        (value) async {
          FFAppState().primaryColor = value!;
          FFAppState().update(() {});
        },
      );
    }),
    Future(() async {
      await actions.getThemeColorByNameAction(
        context,
        FFAppConstants.secondaryColor,
        (value) async {
          FFAppState().secondaryColor = value!;
          FFAppState().update(() {});
        },
      );
    }),
    Future(() async {
      await actions.getThemeColorByNameAction(
        context,
        FFAppConstants.navBarColor,
        (value) async {
          FFAppState().navBarColor = value!;
          FFAppState().update(() {});
        },
      );
    }),
  ]);
}

Future refreshAppColorSwitch(BuildContext context) async {
  await Future.wait([
    Future(() async {
      await actions.getThemeColorByNameSwitchAction(
        context,
        FFAppConstants.primaryColor,
        (value) async {
          FFAppState().primaryColor = value!;
        },
      );
    }),
    Future(() async {
      await actions.getThemeColorByNameSwitchAction(
        context,
        FFAppConstants.secondaryColor,
        (value) async {
          FFAppState().secondaryColor = value!;
        },
      );
    }),
    Future(() async {
      await actions.getThemeColorByNameSwitchAction(
        context,
        FFAppConstants.navBarColor,
        (value) async {
          FFAppState().navBarColor = value!;
        },
      );
    }),
  ]);
}
