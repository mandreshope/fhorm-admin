import '/backend/schema/structs/index.dart';
import '/components/label_form/label_form_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'region_dropdown_field_component_widget.dart'
    show RegionDropdownFieldComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RegionDropdownFieldComponentModel
    extends FlutterFlowModel<RegionDropdownFieldComponentWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for LabelForm component.
  late LabelFormModel labelFormModel;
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
  void initState(BuildContext context) {
    labelFormModel = createModel(context, () => LabelFormModel());
  }

  @override
  void dispose() {
    labelFormModel.dispose();
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        widgetParameters: {
          'label': debugSerializeParam(
            widget?.label,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=RegionDropdownFieldComponent',
            searchReference:
                'reference=ShcKDwoFbGFiZWwSBnBnYnFnNXIECAMgAVAAWgVsYWJlbA==',
            name: 'String',
            nullable: true,
          ),
          'hintText': debugSerializeParam(
            widget?.hintText,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=RegionDropdownFieldComponent',
            searchReference:
                'reference=ShoKEgoIaGludFRleHQSBnZ3a3djdnIECAMgAVAAWghoaW50VGV4dA==',
            name: 'String',
            nullable: true,
          ),
          'isRequired': debugSerializeParam(
            widget?.isRequired,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=RegionDropdownFieldComponent',
            searchReference:
                'reference=SiUKFAoKaXNSZXF1aXJlZBIGZjd1eGtzKgcSBWZhbHNlcgQIBSAAUABaCmlzUmVxdWlyZWQ=',
            name: 'bool',
            nullable: false,
          ),
          'regions': debugSerializeParam(
            widget?.regions,
            ParamType.DataStruct,
            isList: true,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=RegionDropdownFieldComponent',
            searchReference:
                'reference=Si4KEQoHcmVnaW9ucxIGaWFpMnB1chkSAggUIAAqERIPCgZSZWdpb24SBTFhdGdjUABaB3JlZ2lvbnM=',
            name: 'Region',
            nullable: true,
          ),
          'onChange': debugSerializeParam(
            widget?.onChange,
            ParamType.Action,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=RegionDropdownFieldComponent',
            searchReference:
                'reference=ShoKEgoIb25DaGFuZ2USBm1xbHkwM3IECBUgAFAAWghvbkNoYW5nZQ==',
            name: 'Future Function()',
            nullable: true,
          )
        }.withoutNulls,
        widgetStates: {
          'dropDownValue': debugSerializeParam(
            dropDownValue,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=RegionDropdownFieldComponent',
            name: 'String',
            nullable: true,
          )
        },
        generatorVariables: debugGeneratorVariables,
        backendQueries: debugBackendQueries,
        componentStates: {
          'labelFormModel (LabelForm)':
              labelFormModel?.toWidgetClassDebugData(),
          ...widgetBuilderComponents.map(
            (key, value) => MapEntry(
              key,
              value.toWidgetClassDebugData(),
            ),
          ),
        }.withoutNulls,
        link:
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=RegionDropdownFieldComponent',
        searchReference:
            'reference=OhxSZWdpb25Ecm9wZG93bkZpZWxkQ29tcG9uZW50UABaHFJlZ2lvbkRyb3Bkb3duRmllbGRDb21wb25lbnQ=',
        widgetClassName: 'RegionDropdownFieldComponent',
      );
}
