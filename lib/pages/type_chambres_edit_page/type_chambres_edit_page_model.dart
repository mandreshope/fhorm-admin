import '/backend/schema/structs/index.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/night_mode_button/night_mode_button_widget.dart';
import '/components/primary_button/primary_button_widget.dart';
import '/components/secondary_button/secondary_button_widget.dart';
import '/components/sub_nav_bar_component/sub_nav_bar_component_widget.dart';
import '/components/text_field_component/text_field_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'type_chambres_edit_page_widget.dart' show TypeChambresEditPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TypeChambresEditPageModel
    extends FlutterFlowModel<TypeChambresEditPageWidget> {
  ///  Local state fields for this page.

  TypeChambreStruct? _typeChambresState;
  set typeChambresState(TypeChambreStruct? value) {
    _typeChambresState = value;
    debugLogWidgetClass(this);
  }

  TypeChambreStruct? get typeChambresState =>
      _typeChambresState?..logger = () => debugLogWidgetClass(this);
  void updateTypeChambresStateStruct(Function(TypeChambreStruct) updateFn) {
    updateFn(typeChambresState ??= TypeChambreStruct());
    debugLogWidgetClass(this);
  }

  bool _loadingState = false;
  set loadingState(bool value) {
    _loadingState = value;
    debugLogWidgetClass(this);
  }

  bool get loadingState => _loadingState;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for NavBar component.
  late NavBarModel navBarModel;
  // Model for SubNavBarComponent component.
  late SubNavBarComponentModel subNavBarComponentModel;
  // Model for NightModeButton component.
  late NightModeButtonModel nightModeButtonModel;
  // Model for CancelSecondaryButton.
  late SecondaryButtonModel cancelSecondaryButtonModel;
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
    cancelSecondaryButtonModel =
        createModel(context, () => SecondaryButtonModel());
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
    cancelSecondaryButtonModel.dispose();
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
        widgetParameters: {
          'id': debugSerializeParam(
            widget?.id,
            ParamType.int,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=TypeChambresEditPage',
            searchReference:
                'reference=ShQKDAoCaWQSBjZ5NWlwZnIECAEgAVABWgJpZA==',
            name: 'int',
            nullable: true,
          )
        }.withoutNulls,
        localStates: {
          'typeChambresState': debugSerializeParam(
            typeChambresState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=TypeChambresEditPage',
            searchReference:
                'reference=QjgKGgoRdHlwZUNoYW1icmVzU3RhdGUSBW1heTJschoIFCoWEhQKC1R5cGVDaGFtYnJlEgV6bHdrblABWhF0eXBlQ2hhbWJyZXNTdGF0ZWIUVHlwZUNoYW1icmVzRWRpdFBhZ2U=',
            name: 'TypeChambre',
            nullable: true,
          ),
          'loadingState': debugSerializeParam(
            loadingState,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=TypeChambresEditPage',
            searchReference:
                'reference=QiYKFQoMbG9hZGluZ1N0YXRlEgVzbTA4byoHEgVmYWxzZXIECAUgAVABWgxsb2FkaW5nU3RhdGViFFR5cGVDaGFtYnJlc0VkaXRQYWdl',
            name: 'bool',
            nullable: false,
          )
        },
        actionOutputs: {
          'isValidate': debugSerializeParam(
            isValidate,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=TypeChambresEditPage',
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
          'cancelSecondaryButtonModel (CancelSecondaryButton)':
              cancelSecondaryButtonModel?.toWidgetClassDebugData(),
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
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=TypeChambresEditPage',
        searchReference:
            'reference=OhRUeXBlQ2hhbWJyZXNFZGl0UGFnZVABWhRUeXBlQ2hhbWJyZXNFZGl0UGFnZQ==',
        widgetClassName: 'TypeChambresEditPage',
      );
}
