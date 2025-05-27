import '/components/alert_dialog_component/alert_dialog_component_widget.dart';
import '/components/primary_button/primary_button_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'delete_establishment_dialog_component_widget.dart'
    show DeleteEstablishmentDialogComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DeleteEstablishmentDialogComponentModel
    extends FlutterFlowModel<DeleteEstablishmentDialogComponentWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for PrimaryButton component.
  late PrimaryButtonModel primaryButtonModel;

  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {
    primaryButtonModel = createModel(context, () => PrimaryButtonModel());
  }

  @override
  void dispose() {
    primaryButtonModel.dispose();
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        widgetParameters: {
          'idEtablissement': debugSerializeParam(
            widget?.idEtablissement,
            ParamType.int,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=DeleteEstablishmentDialogComponent',
            searchReference:
                'reference=SiEKGQoPaWRFdGFibGlzc2VtZW50EgZmYm92NWVyBAgBIAFQAFoPaWRFdGFibGlzc2VtZW50',
            name: 'int',
            nullable: true,
          )
        }.withoutNulls,
        generatorVariables: debugGeneratorVariables,
        backendQueries: debugBackendQueries,
        componentStates: {
          'primaryButtonModel (PrimaryButton)':
              primaryButtonModel?.toWidgetClassDebugData(),
          ...widgetBuilderComponents.map(
            (key, value) => MapEntry(
              key,
              value.toWidgetClassDebugData(),
            ),
          ),
        }.withoutNulls,
        link:
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=DeleteEstablishmentDialogComponent',
        searchReference:
            'reference=OiJEZWxldGVFc3RhYmxpc2htZW50RGlhbG9nQ29tcG9uZW50UABaIkRlbGV0ZUVzdGFibGlzaG1lbnREaWFsb2dDb21wb25lbnQ=',
        widgetClassName: 'DeleteEstablishmentDialogComponent',
      );
}
