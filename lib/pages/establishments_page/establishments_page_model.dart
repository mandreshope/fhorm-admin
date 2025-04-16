import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/components/delete_dialog_component/delete_dialog_component_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import '/index.dart';
import 'establishments_page_widget.dart' show EstablishmentsPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EstablishmentsPageModel
    extends FlutterFlowModel<EstablishmentsPageWidget> {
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

  // Stores action output result for [Backend Call - API (getEstablishments)] action in EstablishmentsPage widget.
  ApiCallResponse? _apiResultEstablishments;
  set apiResultEstablishments(ApiCallResponse? value) {
    _apiResultEstablishments = value;
    debugLogWidgetClass(this);
  }

  ApiCallResponse? get apiResultEstablishments => _apiResultEstablishments;

  // Model for NavBar component.
  late NavBarModel navBarModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<EtablissementStruct>();

  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());

    debugLogWidgetClass(this);
  }

  @override
  void dispose() {
    navBarModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();

    paginatedDataTableController.dispose();
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        localStates: {
          'establishmentsState': debugSerializeParam(
            establishmentsState,
            ParamType.DataStruct,
            isList: true,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentsPage',
            searchReference:
                'reference=Qj4KHAoTZXN0YWJsaXNobWVudHNTdGF0ZRIFcWk2YjFyHhICCBQqGBIWCg1FdGFibGlzc2VtZW50EgVsbnRoMVABWhNlc3RhYmxpc2htZW50c1N0YXRlYhJFc3RhYmxpc2htZW50c1BhZ2U=',
            name: 'Etablissement',
            nullable: false,
          )
        },
        widgetStates: {
          'textFieldText': debugSerializeParam(
            textController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentsPage',
            name: 'String',
            nullable: true,
          )
        },
        actionOutputs: {
          'apiResultEstablishments': debugSerializeParam(
            apiResultEstablishments,
            ParamType.ApiResponse,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentsPage',
            name: 'ApiCallResponse',
            nullable: true,
          )
        },
        generatorVariables: debugGeneratorVariables,
        backendQueries: debugBackendQueries,
        componentStates: {
          'navBarModel (NavBar)': navBarModel?.toWidgetClassDebugData(),
          ...widgetBuilderComponents.map(
            (key, value) => MapEntry(
              key,
              value.toWidgetClassDebugData(),
            ),
          ),
        }.withoutNulls,
        link:
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=EstablishmentsPage',
        searchReference:
            'reference=OhJFc3RhYmxpc2htZW50c1BhZ2VQAVoSRXN0YWJsaXNobWVudHNQYWdl',
        widgetClassName: 'EstablishmentsPage',
      );
}
