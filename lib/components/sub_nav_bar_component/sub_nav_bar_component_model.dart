import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'sub_nav_bar_component_widget.dart' show SubNavBarComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SubNavBarComponentModel
    extends FlutterFlowModel<SubNavBarComponentWidget> {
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
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=SubNavBarComponent',
            searchReference:
                'reference=SiMKGwoRc2VsZWN0ZWRQYWdlSW5kZXgSBnY0cjA2aHIECAEgAVAAWhFzZWxlY3RlZFBhZ2VJbmRleA==',
            name: 'int',
            nullable: true,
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
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=SubNavBarComponent',
        searchReference:
            'reference=OhJTdWJOYXZCYXJDb21wb25lbnRQAFoSU3ViTmF2QmFyQ29tcG9uZW50',
        widgetClassName: 'SubNavBarComponent',
      );
}
