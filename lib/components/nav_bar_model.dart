import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import '/index.dart';
import 'nav_bar_widget.dart' show NavBarWidget;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class NavBarModel extends FlutterFlowModel<NavBarWidget> {
  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        widgetParameters: {
          'selectedPageIndex': debugSerializeParam(
            widget?.selectedPageIndex,
            ParamType.int,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=NavBar',
            searchReference:
                'reference=SigKGwoRc2VsZWN0ZWRQYWdlSW5kZXgSBjB5emkxaCoDEgEwcgQIASABUABaEXNlbGVjdGVkUGFnZUluZGV4',
            name: 'int',
            nullable: false,
          )
        }.withoutNulls,
        generatorVariables: debugGeneratorVariables,
        backendQueries: debugBackendQueries,
        componentStates: {
          ...widgetBuilderComponents.map(
            (key, value) => MapEntry(
              key,
              value.toWidgetClassDebugData(),
            ),
          ),
        }.withoutNulls,
        link:
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=NavBar',
        searchReference: 'reference=OgZOYXZCYXJQAFoGTmF2QmFy',
        widgetClassName: 'NavBar',
      );
}
