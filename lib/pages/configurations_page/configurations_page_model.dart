import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/sub_nav_bar_component/sub_nav_bar_component_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import 'configurations_page_widget.dart' show ConfigurationsPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ConfigurationsPageModel
    extends FlutterFlowModel<ConfigurationsPageWidget> {
  ///  Local state fields for this page.

  late LoggableList<EtablissementStruct> _establishmentsState =
      LoggableList([]);
  set establishmentsState(List<EtablissementStruct> value) {
    if (value != null) {
      _establishmentsState = LoggableList(value);
    }

    debugLogWidgetClass(this);
  }

  List<EtablissementStruct> get establishmentsState =>
      _establishmentsState?..logger = () => debugLogWidgetClass(this);
  void addToEstablishmentsState(EtablissementStruct item) =>
      establishmentsState.add(item);
  void removeFromEstablishmentsState(EtablissementStruct item) =>
      establishmentsState.remove(item);
  void removeAtIndexFromEstablishmentsState(int index) =>
      establishmentsState.removeAt(index);
  void insertAtIndexInEstablishmentsState(
          int index, EtablissementStruct item) =>
      establishmentsState.insert(index, item);
  void updateEstablishmentsStateAtIndex(
          int index, Function(EtablissementStruct) updateFn) =>
      establishmentsState[index] = updateFn(establishmentsState[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getEstablishments)] action in ConfigurationsPage widget.
  ApiCallResponse? _apiResultEstablishments;
  set apiResultEstablishments(ApiCallResponse? value) {
    _apiResultEstablishments = value;
    debugLogWidgetClass(this);
  }

  ApiCallResponse? get apiResultEstablishments => _apiResultEstablishments;

  // Model for NavBar component.
  late NavBarModel navBarModel;
  // Model for SubNavBarComponent component.
  late SubNavBarComponentModel subNavBarComponentModel;

  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());
    subNavBarComponentModel =
        createModel(context, () => SubNavBarComponentModel());

    debugLogWidgetClass(this);
  }

  @override
  void dispose() {
    navBarModel.dispose();
    subNavBarComponentModel.dispose();
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        localStates: {
          'establishmentsState': debugSerializeParam(
            establishmentsState,
            ParamType.DataStruct,
            isList: true,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ConfigurationsPage',
            searchReference:
                'reference=Qj4KHAoTZXN0YWJsaXNobWVudHNTdGF0ZRIFcWk2YjFyHhICCBQqGBIWCg1FdGFibGlzc2VtZW50EgVsbnRoMVABWhNlc3RhYmxpc2htZW50c1N0YXRlYhJDb25maWd1cmF0aW9uc1BhZ2U=',
            name: 'Etablissement',
            nullable: false,
          )
        },
        actionOutputs: {
          'apiResultEstablishments': debugSerializeParam(
            apiResultEstablishments,
            ParamType.ApiResponse,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ConfigurationsPage',
            name: 'ApiCallResponse',
            nullable: true,
          )
        },
        generatorVariables: debugGeneratorVariables,
        backendQueries: debugBackendQueries,
        componentStates: {
          'navBarModel (NavBar)': navBarModel?.toWidgetClassDebugData(),
          'subNavBarComponentModel (SubNavBarComponent)':
              subNavBarComponentModel?.toWidgetClassDebugData(),
          ...widgetBuilderComponents.map(
            (key, value) => MapEntry(
              key,
              value.toWidgetClassDebugData(),
            ),
          ),
        }.withoutNulls,
        link:
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=ConfigurationsPage',
        searchReference:
            'reference=OhJDb25maWd1cmF0aW9uc1BhZ2VQAVoSQ29uZmlndXJhdGlvbnNQYWdl',
        widgetClassName: 'ConfigurationsPage',
      );
}
