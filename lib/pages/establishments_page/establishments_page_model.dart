import '/backend/schema/structs/index.dart';
import '/components/delete_establishment_dialog_component/delete_establishment_dialog_component_widget.dart';
import '/components/edit_primary_button/edit_primary_button_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/night_mode_button/night_mode_button_widget.dart';
import '/components/primary_icon_button/primary_icon_button_widget.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'establishments_page_widget.dart' show EstablishmentsPageWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EstablishmentsPageModel
    extends FlutterFlowModel<EstablishmentsPageWidget> {
  ///  Local state fields for this page.

  EtablissementPageStruct? _establishmentsState;
  set establishmentsState(EtablissementPageStruct? value) {
    _establishmentsState = value;
    debugLogWidgetClass(this);
  }

  EtablissementPageStruct? get establishmentsState =>
      _establishmentsState?..logger = () => debugLogWidgetClass(this);
  void updateEstablishmentsStateStruct(
      Function(EtablissementPageStruct) updateFn) {
    updateFn(establishmentsState ??= EtablissementPageStruct());
    debugLogWidgetClass(this);
  }

  bool _loadingState = false;
  set loadingState(bool value) {
    _loadingState = value;
    debugLogWidgetClass(this);
  }

  bool get loadingState => _loadingState;

  ///  State fields for stateful widgets in this page.

  // Model for NavBar component.
  late NavBarModel navBarModel;
  // Model for NightModeButton component.
  late NightModeButtonModel nightModeButtonModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Model for PrimaryIconButton component.
  late PrimaryIconButtonModel primaryIconButtonModel;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<EtablissementStruct>();
  // Models for EditPrimaryButton dynamic component.
  late FlutterFlowDynamicModels<EditPrimaryButtonModel> editPrimaryButtonModels;

  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());
    nightModeButtonModel = createModel(context, () => NightModeButtonModel());
    primaryIconButtonModel =
        createModel(context, () => PrimaryIconButtonModel());
    editPrimaryButtonModels =
        FlutterFlowDynamicModels(() => EditPrimaryButtonModel());

    debugLogWidgetClass(this);
  }

  @override
  void dispose() {
    navBarModel.dispose();
    nightModeButtonModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();

    primaryIconButtonModel.dispose();
    paginatedDataTableController.dispose();
    editPrimaryButtonModels.dispose();
  }

  /// Action blocks.
  Future refreshEstablissements(BuildContext context) async {
    await actions.getEtablissementsApiAction(
      (data) async {
        establishmentsState = functions.sortEtablissementsByNameFunction(
            data, FFAppState().sortEtablissementByName);
      },
      (message) async {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Une erreur est survenue lors du téléchargemen des données.',
              style: GoogleFonts.poppins(
                color: FlutterFlowTheme.of(context).primaryText,
                fontWeight: FontWeight.normal,
                fontSize: 12.0,
              ),
            ),
            duration: Duration(milliseconds: 4000),
            backgroundColor: FlutterFlowTheme.of(context).secondary,
          ),
        );
      },
      0,
    );
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        localStates: {
          'establishmentsState': debugSerializeParam(
            establishmentsState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentsPage',
            searchReference:
                'reference=QkAKHAoTZXN0YWJsaXNobWVudHNTdGF0ZRIFcWk2YjFyIAgUKhwSGgoRRXRhYmxpc3NlbWVudFBhZ2USBWZ5bDB5UAFaE2VzdGFibGlzaG1lbnRzU3RhdGViEkVzdGFibGlzaG1lbnRzUGFnZQ==',
            name: 'EtablissementPage',
            nullable: true,
          ),
          'loadingState': debugSerializeParam(
            loadingState,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentsPage',
            searchReference:
                'reference=QiYKFQoMbG9hZGluZ1N0YXRlEgVuMHR4cioHEgVmYWxzZXIECAUgAVABWgxsb2FkaW5nU3RhdGViEkVzdGFibGlzaG1lbnRzUGFnZQ==',
            name: 'bool',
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
        generatorVariables: debugGeneratorVariables,
        backendQueries: debugBackendQueries,
        componentStates: {
          'navBarModel (NavBar)': navBarModel?.toWidgetClassDebugData(),
          'nightModeButtonModel (NightModeButton)':
              nightModeButtonModel?.toWidgetClassDebugData(),
          'primaryIconButtonModel (PrimaryIconButton)':
              primaryIconButtonModel?.toWidgetClassDebugData(),
          ...widgetBuilderComponents.map(
            (key, value) => MapEntry(
              key,
              value.toWidgetClassDebugData(),
            ),
          ),
        }.withoutNulls,
        dynamicComponentStates: {
          'editPrimaryButtonModels (List<EditPrimaryButton>)':
              editPrimaryButtonModels?.toDynamicWidgetClassDebugData(),
        }.withoutNulls,
        link:
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=EstablishmentsPage',
        searchReference:
            'reference=OhJFc3RhYmxpc2htZW50c1BhZ2VQAVoSRXN0YWJsaXNobWVudHNQYWdl',
        widgetClassName: 'EstablishmentsPage',
      );
}
