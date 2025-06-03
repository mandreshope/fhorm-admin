import '/backend/schema/structs/index.dart';
import '/components/delete_user_dialog_component/delete_user_dialog_component_widget.dart';
import '/components/edit_primary_button/edit_primary_button_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/night_mode_button/night_mode_button_widget.dart';
import '/components/primary_icon_button/primary_icon_button_widget.dart';
import '/components/sub_nav_bar_component/sub_nav_bar_component_widget.dart';
import '/components/user_profile_component/user_profile_component_widget.dart';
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
import 'users_page_widget.dart' show UsersPageWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class UsersPageModel extends FlutterFlowModel<UsersPageWidget> {
  ///  Local state fields for this page.

  UtilisateurPageStruct? _utilisateursState;
  set utilisateursState(UtilisateurPageStruct? value) {
    _utilisateursState = value;
    debugLogWidgetClass(this);
  }

  UtilisateurPageStruct? get utilisateursState =>
      _utilisateursState?..logger = () => debugLogWidgetClass(this);
  void updateUtilisateursStateStruct(Function(UtilisateurPageStruct) updateFn) {
    updateFn(utilisateursState ??= UtilisateurPageStruct());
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
  // Model for SubNavBarComponent component.
  late SubNavBarComponentModel subNavBarComponentModel;
  // Model for NightModeButton component.
  late NightModeButtonModel nightModeButtonModel;
  // Model for UserProfileComponent component.
  late UserProfileComponentModel userProfileComponentModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Model for PrimaryIconButton component.
  late PrimaryIconButtonModel primaryIconButtonModel;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<UtilisateurStruct>();
  // Models for EditPrimaryButton dynamic component.
  late FlutterFlowDynamicModels<EditPrimaryButtonModel> editPrimaryButtonModels;

  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());
    subNavBarComponentModel =
        createModel(context, () => SubNavBarComponentModel());
    nightModeButtonModel = createModel(context, () => NightModeButtonModel());
    userProfileComponentModel =
        createModel(context, () => UserProfileComponentModel());
    primaryIconButtonModel =
        createModel(context, () => PrimaryIconButtonModel());
    editPrimaryButtonModels =
        FlutterFlowDynamicModels(() => EditPrimaryButtonModel());

    debugLogWidgetClass(this);
  }

  @override
  void dispose() {
    navBarModel.dispose();
    subNavBarComponentModel.dispose();
    nightModeButtonModel.dispose();
    userProfileComponentModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();

    primaryIconButtonModel.dispose();
    paginatedDataTableController.dispose();
    editPrimaryButtonModels.dispose();
  }

  /// Action blocks.
  Future refreshUtilisateurs(BuildContext context) async {
    await actions.getUtilisateursApiAction(
      (data) async {
        utilisateursState = functions.sortUsersByNameFunction(
            data, FFAppState().sortUsersByName);
      },
      (message) async {},
      0,
    );
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        localStates: {
          'utilisateursState': debugSerializeParam(
            utilisateursState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=UsersPage',
            searchReference:
                'reference=QjwKGgoRdXRpbGlzYXRldXJzU3RhdGUSBXFpNmIxch4IFCoaEhgKD1V0aWxpc2F0ZXVyUGFnZRIFNW54ODhQAVoRdXRpbGlzYXRldXJzU3RhdGViCVVzZXJzUGFnZQ==',
            name: 'UtilisateurPage',
            nullable: true,
          ),
          'loadingState': debugSerializeParam(
            loadingState,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=UsersPage',
            searchReference:
                'reference=QiYKFQoMbG9hZGluZ1N0YXRlEgU5aG41YSoHEgVmYWxzZXIECAUgAVABWgxsb2FkaW5nU3RhdGViCVVzZXJzUGFnZQ==',
            name: 'bool',
            nullable: false,
          )
        },
        widgetStates: {
          'textFieldText': debugSerializeParam(
            textController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=UsersPage',
            name: 'String',
            nullable: true,
          )
        },
        generatorVariables: debugGeneratorVariables,
        backendQueries: debugBackendQueries,
        componentStates: {
          'navBarModel (NavBar)': navBarModel?.toWidgetClassDebugData(),
          'subNavBarComponentModel (SubNavBarComponent)':
              subNavBarComponentModel?.toWidgetClassDebugData(),
          'nightModeButtonModel (NightModeButton)':
              nightModeButtonModel?.toWidgetClassDebugData(),
          'userProfileComponentModel (UserProfileComponent)':
              userProfileComponentModel?.toWidgetClassDebugData(),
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
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=UsersPage',
        searchReference: 'reference=OglVc2Vyc1BhZ2VQAVoJVXNlcnNQYWdl',
        widgetClassName: 'UsersPage',
      );
}
