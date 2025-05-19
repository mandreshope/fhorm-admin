import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'primary_button_widget.dart' show PrimaryButtonWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PrimaryButtonModel extends FlutterFlowModel<PrimaryButtonWidget> {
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
          'text': debugSerializeParam(
            widget?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=PrimaryButton',
            searchReference:
                'reference=ShYKDgoEdGV4dBIGa2lxcmxzcgQIAyABUABaBHRleHQ=',
            name: 'String',
            nullable: true,
          ),
          'onTap': debugSerializeParam(
            widget?.onTap,
            ParamType.Action,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=PrimaryButton',
            searchReference:
                'reference=ShcKDwoFb25UYXASBmp3NHlsd3IECBUgAFAAWgVvblRhcA==',
            name: 'Future Function()',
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
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=PrimaryButton',
        searchReference:
            'reference=Og1QcmltYXJ5QnV0dG9uUABaDVByaW1hcnlCdXR0b24=',
        widgetClassName: 'PrimaryButton',
      );
}
