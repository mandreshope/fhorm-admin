import '/backend/schema/structs/index.dart';
import '/components/delete_type_cuisine_dialog_component/delete_type_cuisine_dialog_component_widget.dart';
import '/components/edit_primary_button/edit_primary_button_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/night_mode_button/night_mode_button_widget.dart';
import '/components/primary_icon_button/primary_icon_button_widget.dart';
import '/components/sub_nav_bar_component/sub_nav_bar_component_widget.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'type_cuisines_page_widget.dart' show TypeCuisinesPageWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TypeCuisinesPageModel extends FlutterFlowModel<TypeCuisinesPageWidget> {
  ///  Local state fields for this page.

  TypeCuisinePageStruct? _typeCuisinesState;
  set typeCuisinesState(TypeCuisinePageStruct? value) {
    _typeCuisinesState = value;
    debugLogWidgetClass(this);
  }

  TypeCuisinePageStruct? get typeCuisinesState =>
      _typeCuisinesState?..logger = () => debugLogWidgetClass(this);
  void updateTypeCuisinesStateStruct(Function(TypeCuisinePageStruct) updateFn) {
    updateFn(typeCuisinesState ??= TypeCuisinePageStruct());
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
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Model for PrimaryIconButton component.
  late PrimaryIconButtonModel primaryIconButtonModel;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<TypeCuisineStruct>();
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
    textFieldFocusNode?.dispose();
    textController?.dispose();

    primaryIconButtonModel.dispose();
    paginatedDataTableController.dispose();
    editPrimaryButtonModels.dispose();
  }

  /// Action blocks.
  Future refreshTypeCuisines(BuildContext context) async {
    await actions.getTypeCuisinesApiAction(
      (data) async {
        typeCuisinesState = data;
      },
      (message) async {},
      0,
    );
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        localStates: {
          'typeCuisinesState': debugSerializeParam(
            typeCuisinesState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=TypeCuisinesPage',
            searchReference:
                'reference=QjwKGgoRdHlwZUN1aXNpbmVzU3RhdGUSBXFpNmIxch4IFCoaEhgKD1R5cGVDdWlzaW5lUGFnZRIFaW9zMGZQAVoRdHlwZUN1aXNpbmVzU3RhdGViEFR5cGVDdWlzaW5lc1BhZ2U=',
            name: 'TypeCuisinePage',
            nullable: true,
          ),
          'loadingState': debugSerializeParam(
            loadingState,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=TypeCuisinesPage',
            searchReference:
                'reference=QiYKFQoMbG9hZGluZ1N0YXRlEgVtN2h4ZCoHEgVmYWxzZXIECAUgAVABWgxsb2FkaW5nU3RhdGViEFR5cGVDdWlzaW5lc1BhZ2U=',
            name: 'bool',
            nullable: false,
          )
        },
        widgetStates: {
          'textFieldText': debugSerializeParam(
            textController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=TypeCuisinesPage',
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
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=TypeCuisinesPage',
        searchReference:
            'reference=OhBUeXBlQ3Vpc2luZXNQYWdlUAFaEFR5cGVDdWlzaW5lc1BhZ2U=',
        widgetClassName: 'TypeCuisinesPage',
      );
}
