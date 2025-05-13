import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'site_web_field_component_widget.dart' show SiteWebFieldComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SiteWebFieldComponentModel
    extends FlutterFlowModel<SiteWebFieldComponentWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        widgetParameters: {
          'label': debugSerializeParam(
            widget?.label,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=SiteWebFieldComponent',
            searchReference:
                'reference=ShcKDwoFbGFiZWwSBnBnYnFnNXIECAMgAVAAWgVsYWJlbA==',
            name: 'String',
            nullable: true,
          ),
          'hintText': debugSerializeParam(
            widget?.hintText,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=SiteWebFieldComponent',
            searchReference:
                'reference=ShoKEgoIaGludFRleHQSBnZ3a3djdnIECAMgAVAAWghoaW50VGV4dA==',
            name: 'String',
            nullable: true,
          ),
          'isRequired': debugSerializeParam(
            widget?.isRequired,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=SiteWebFieldComponent',
            searchReference:
                'reference=SiUKFAoKaXNSZXF1aXJlZBIGZjd1eGtzKgcSBWZhbHNlcgQIBSAAUABaCmlzUmVxdWlyZWQ=',
            name: 'bool',
            nullable: false,
          ),
          'maxLines': debugSerializeParam(
            widget?.maxLines,
            ParamType.int,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=SiteWebFieldComponent',
            searchReference:
                'reference=Sh8KEgoIbWF4TGluZXMSBnVtdnRubioDEgExcgQIASAAUABaCG1heExpbmVz',
            name: 'int',
            nullable: false,
          ),
          'minLines': debugSerializeParam(
            widget?.minLines,
            ParamType.int,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=SiteWebFieldComponent',
            searchReference:
                'reference=Sh8KEgoIbWluTGluZXMSBjlzenQ2cCoDEgExcgQIASAAUABaCG1pbkxpbmVz',
            name: 'int',
            nullable: false,
          )
        }.withoutNulls,
        widgetStates: {
          'textFieldText': debugSerializeParam(
            textController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=SiteWebFieldComponent',
            name: 'String',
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
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=SiteWebFieldComponent',
        searchReference:
            'reference=OhVTaXRlV2ViRmllbGRDb21wb25lbnRQAFoVU2l0ZVdlYkZpZWxkQ29tcG9uZW50',
        widgetClassName: 'SiteWebFieldComponent',
      );
}
