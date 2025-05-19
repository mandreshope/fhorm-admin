import '/backend/schema/structs/index.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/night_mode_button/night_mode_button_widget.dart';
import '/components/primary_button/primary_button_widget.dart';
import '/components/sub_nav_bar_component/sub_nav_bar_component_widget.dart';
import '/components/text_field_component/text_field_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'categories_add_page_widget.dart' show CategoriesAddPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CategoriesAddPageModel extends FlutterFlowModel<CategoriesAddPageWidget> {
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

  RolePageStruct? _rolesState;
  set rolesState(RolePageStruct? value) {
    _rolesState = value;
    debugLogWidgetClass(this);
  }

  RolePageStruct? get rolesState =>
      _rolesState?..logger = () => debugLogWidgetClass(this);
  void updateRolesStateStruct(Function(RolePageStruct) updateFn) {
    updateFn(rolesState ??= RolePageStruct());
    debugLogWidgetClass(this);
  }

  int? _roleSelectedState;
  set roleSelectedState(int? value) {
    _roleSelectedState = value;
    debugLogWidgetClass(this);
  }

  int? get roleSelectedState => _roleSelectedState;

  DateTime? _birthdateSelectedState;
  set birthdateSelectedState(DateTime? value) {
    _birthdateSelectedState = value;
    debugLogWidgetClass(this);
  }

  DateTime? get birthdateSelectedState => _birthdateSelectedState;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for NavBar component.
  late NavBarModel navBarModel;
  // Model for SubNavBarComponent component.
  late SubNavBarComponentModel subNavBarComponentModel;
  // Model for NightModeButton component.
  late NightModeButtonModel nightModeButtonModel;
  // Model for PrimaryButton component.
  late PrimaryButtonModel primaryButtonModel;
  // Stores action output result for [Validate Form] action in PrimaryButton widget.
  bool? isValidate;
  // Model for NomTextFieldComponent.
  late TextFieldComponentModel nomTextFieldComponentModel;
  // Model for DescriptionTextFieldComponent.
  late TextFieldComponentModel descriptionTextFieldComponentModel;

  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());
    subNavBarComponentModel =
        createModel(context, () => SubNavBarComponentModel());
    nightModeButtonModel = createModel(context, () => NightModeButtonModel());
    primaryButtonModel = createModel(context, () => PrimaryButtonModel());
    nomTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    descriptionTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    nomTextFieldComponentModel.textControllerValidator =
        _formTextFieldValidator1;
    descriptionTextFieldComponentModel.textControllerValidator =
        _formTextFieldValidator2;

    debugLogWidgetClass(this);
  }

  @override
  void dispose() {
    navBarModel.dispose();
    subNavBarComponentModel.dispose();
    nightModeButtonModel.dispose();
    primaryButtonModel.dispose();
    nomTextFieldComponentModel.dispose();
    descriptionTextFieldComponentModel.dispose();
  }

  /// Additional helper methods.

  String? _formTextFieldValidator1(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'hintText is required';
    }

    return null;
  }

  String? _formTextFieldValidator2(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'hintText is required';
    }

    return null;
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        localStates: {
          'establishmentsState': debugSerializeParam(
            establishmentsState,
            ParamType.DataStruct,
            isList: true,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=CategoriesAddPage',
            searchReference:
                'reference=Qj4KHAoTZXN0YWJsaXNobWVudHNTdGF0ZRIFcWk2YjFyHhICCBQqGBIWCg1FdGFibGlzc2VtZW50EgVsbnRoMVABWhNlc3RhYmxpc2htZW50c1N0YXRlYhFDYXRlZ29yaWVzQWRkUGFnZQ==',
            name: 'Etablissement',
            nullable: false,
          ),
          'rolesState': debugSerializeParam(
            rolesState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=CategoriesAddPage',
            searchReference:
                'reference=Qi4KEwoKcm9sZXNTdGF0ZRIFeHV1NDNyFwgUKhMSEQoIUm9sZVBhZ2USBWN3bXlmUAFaCnJvbGVzU3RhdGViEUNhdGVnb3JpZXNBZGRQYWdl',
            name: 'RolePage',
            nullable: true,
          ),
          'roleSelectedState': debugSerializeParam(
            roleSelectedState,
            ParamType.int,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=CategoriesAddPage',
            searchReference:
                'reference=QiAKGgoRcm9sZVNlbGVjdGVkU3RhdGUSBThyb2R3cgIIAVABWhFyb2xlU2VsZWN0ZWRTdGF0ZWIRQ2F0ZWdvcmllc0FkZFBhZ2U=',
            name: 'int',
            nullable: true,
          ),
          'birthdateSelectedState': debugSerializeParam(
            birthdateSelectedState,
            ParamType.DateTime,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=CategoriesAddPage',
            searchReference:
                'reference=QicKHwoWYmlydGhkYXRlU2VsZWN0ZWRTdGF0ZRIFaGR1ZmFyBAgIIAFQAVoWYmlydGhkYXRlU2VsZWN0ZWRTdGF0ZWIRQ2F0ZWdvcmllc0FkZFBhZ2U=',
            name: 'DateTime',
            nullable: true,
          )
        },
        actionOutputs: {
          'isValidate': debugSerializeParam(
            isValidate,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=CategoriesAddPage',
            name: 'bool',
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
          'primaryButtonModel (PrimaryButton)':
              primaryButtonModel?.toWidgetClassDebugData(),
          'nomTextFieldComponentModel (NomTextFieldComponent)':
              nomTextFieldComponentModel?.toWidgetClassDebugData(),
          'descriptionTextFieldComponentModel (DescriptionTextFieldComponent)':
              descriptionTextFieldComponentModel?.toWidgetClassDebugData(),
          ...widgetBuilderComponents.map(
            (key, value) => MapEntry(
              key,
              value.toWidgetClassDebugData(),
            ),
          ),
        }.withoutNulls,
        link:
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=CategoriesAddPage',
        searchReference:
            'reference=OhFDYXRlZ29yaWVzQWRkUGFnZVABWhFDYXRlZ29yaWVzQWRkUGFnZQ==',
        widgetClassName: 'CategoriesAddPage',
      );
}
