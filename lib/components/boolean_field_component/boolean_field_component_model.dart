import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'boolean_field_component_widget.dart' show BooleanFieldComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class BooleanFieldComponentModel
    extends FlutterFlowModel<BooleanFieldComponentWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Switch widget.
  bool? _switchValue;
  set switchValue(bool? value) {
    _switchValue = value;
    debugLogWidgetClass(this);
  }

  bool? get switchValue => _switchValue;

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
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=BooleanFieldComponent',
            searchReference:
                'reference=ShcKDwoFbGFiZWwSBnBnYnFnNXIECAMgAVAAWgVsYWJlbA==',
            name: 'String',
            nullable: true,
          ),
          'hintText': debugSerializeParam(
            widget?.hintText,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=BooleanFieldComponent',
            searchReference:
                'reference=ShoKEgoIaGludFRleHQSBnZ3a3djdnIECAMgAVAAWghoaW50VGV4dA==',
            name: 'String',
            nullable: true,
          ),
          'isRequired': debugSerializeParam(
            widget?.isRequired,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=BooleanFieldComponent',
            searchReference:
                'reference=SiUKFAoKaXNSZXF1aXJlZBIGZjd1eGtzKgcSBWZhbHNlcgQIBSAAUABaCmlzUmVxdWlyZWQ=',
            name: 'bool',
            nullable: false,
          )
        }.withoutNulls,
        widgetStates: {
          'switchValue': debugSerializeParam(
            switchValue,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=BooleanFieldComponent',
            name: 'bool',
            nullable: true,
          )
        },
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
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=BooleanFieldComponent',
        searchReference:
            'reference=OhVCb29sZWFuRmllbGRDb21wb25lbnRQAFoVQm9vbGVhbkZpZWxkQ29tcG9uZW50',
        widgetClassName: 'BooleanFieldComponent',
      );
}
