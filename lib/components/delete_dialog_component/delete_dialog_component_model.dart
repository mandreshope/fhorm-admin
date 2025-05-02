import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'delete_dialog_component_widget.dart' show DeleteDialogComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DeleteDialogComponentModel
    extends FlutterFlowModel<DeleteDialogComponentWidget> {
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
          'idEtablissement': debugSerializeParam(
            widget?.idEtablissement,
            ParamType.int,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=DeleteDialogComponent',
            searchReference:
                'reference=SiEKGQoPaWRFdGFibGlzc2VtZW50EgZmYm92NWVyBAgBIAFQAFoPaWRFdGFibGlzc2VtZW50',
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
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=DeleteDialogComponent',
        searchReference:
            'reference=OhVEZWxldGVEaWFsb2dDb21wb25lbnRQAFoVRGVsZXRlRGlhbG9nQ29tcG9uZW50',
        widgetClassName: 'DeleteDialogComponent',
      );
}
