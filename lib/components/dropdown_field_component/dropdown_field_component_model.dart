import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'dropdown_field_component_widget.dart' show DropdownFieldComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DropdownFieldComponentModel
    extends FlutterFlowModel<DropdownFieldComponentWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for DropDown widget.
  String? _dropDownValue;
  set dropDownValue(String? value) {
    _dropDownValue = value;
    debugLogWidgetClass(this);
  }

  String? get dropDownValue => _dropDownValue;

  FormFieldController<String>? dropDownValueController;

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
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=DropdownFieldComponent',
            searchReference:
                'reference=ShcKDwoFbGFiZWwSBnBnYnFnNXIECAMgAVAAWgVsYWJlbA==',
            name: 'String',
            nullable: true,
          ),
          'hintText': debugSerializeParam(
            widget?.hintText,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=DropdownFieldComponent',
            searchReference:
                'reference=ShoKEgoIaGludFRleHQSBnZ3a3djdnIECAMgAVAAWghoaW50VGV4dA==',
            name: 'String',
            nullable: true,
          ),
          'isRequired': debugSerializeParam(
            widget?.isRequired,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=DropdownFieldComponent',
            searchReference:
                'reference=SiUKFAoKaXNSZXF1aXJlZBIGZjd1eGtzKgcSBWZhbHNlcgQIBSAAUABaCmlzUmVxdWlyZWQ=',
            name: 'bool',
            nullable: false,
          )
        }.withoutNulls,
        widgetStates: {
          'dropDownValue': debugSerializeParam(
            dropDownValue,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=DropdownFieldComponent',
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
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=DropdownFieldComponent',
        searchReference:
            'reference=OhZEcm9wZG93bkZpZWxkQ29tcG9uZW50UABaFkRyb3Bkb3duRmllbGRDb21wb25lbnQ=',
        widgetClassName: 'DropdownFieldComponent',
      );
}
