import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'label_form_widget.dart' show LabelFormWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LabelFormModel extends FlutterFlowModel<LabelFormWidget> {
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
          'label': debugSerializeParam(
            widget?.label,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=LabelForm',
            searchReference:
                'reference=ShcKDwoFbGFiZWwSBnRmd3N2cnIECAMgAVAAWgVsYWJlbA==',
            name: 'String',
            nullable: true,
          ),
          'isRequired': debugSerializeParam(
            widget?.isRequired,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=LabelForm',
            searchReference:
                'reference=SiUKFAoKaXNSZXF1aXJlZBIGMm9td2VwKgcSBWZhbHNlcgQIBSAAUABaCmlzUmVxdWlyZWQ=',
            name: 'bool',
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
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=LabelForm',
        searchReference: 'reference=OglMYWJlbEZvcm1QAFoJTGFiZWxGb3Jt',
        widgetClassName: 'LabelForm',
      );
}
