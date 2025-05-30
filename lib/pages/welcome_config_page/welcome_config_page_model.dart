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
import '/actions/actions.dart' as action_blocks;
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'welcome_config_page_widget.dart' show WelcomeConfigPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class WelcomeConfigPageModel extends FlutterFlowModel<WelcomeConfigPageWidget> {
  ///  Local state fields for this page.

  ConfigurationStruct? _configState;
  set configState(ConfigurationStruct? value) {
    _configState = value;
    debugLogWidgetClass(this);
  }

  ConfigurationStruct? get configState =>
      _configState?..logger = () => debugLogWidgetClass(this);
  void updateConfigStateStruct(Function(ConfigurationStruct) updateFn) {
    updateFn(configState ??= ConfigurationStruct());
    debugLogWidgetClass(this);
  }

  bool _loadingState = false;
  set loadingState(bool value) {
    _loadingState = value;
    debugLogWidgetClass(this);
  }

  bool get loadingState => _loadingState;

  late LoggableList<FFUploadedFile> _photosFile = LoggableList([]);
  set photosFile(List<FFUploadedFile> value) {
    if (value != null) {
      _photosFile = LoggableList(value);
    }

    debugLogWidgetClass(this);
  }

  List<FFUploadedFile> get photosFile =>
      _photosFile?..logger = () => debugLogWidgetClass(this);
  void addToPhotosFile(FFUploadedFile item) => photosFile.add(item);
  void removeFromPhotosFile(FFUploadedFile item) => photosFile.remove(item);
  void removeAtIndexFromPhotosFile(int index) => photosFile.removeAt(index);
  void insertAtIndexInPhotosFile(int index, FFUploadedFile item) =>
      photosFile.insert(index, item);
  void updatePhotosFileAtIndex(int index, Function(FFUploadedFile) updateFn) =>
      photosFile[index] = updateFn(photosFile[index]);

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
    descriptionTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    descriptionTextFieldComponentModel.textControllerValidator =
        _formTextFieldValidator;

    debugLogWidgetClass(this);
  }

  @override
  void dispose() {
    navBarModel.dispose();
    subNavBarComponentModel.dispose();
    nightModeButtonModel.dispose();
    primaryButtonModel.dispose();
    descriptionTextFieldComponentModel.dispose();
  }

  /// Additional helper methods.

  String? _formTextFieldValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ce champ est obligatoire';
    }

    return null;
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        localStates: {
          'configState': debugSerializeParam(
            configState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=WelcomeConfigPage',
            searchReference:
                'reference=QjQKFAoLY29uZmlnU3RhdGUSBXlqeHNxchwIFCoYEhYKDUNvbmZpZ3VyYXRpb24SBTVhd3hvUAFaC2NvbmZpZ1N0YXRlYhFXZWxjb21lQ29uZmlnUGFnZQ==',
            name: 'Configuration',
            nullable: true,
          ),
          'loadingState': debugSerializeParam(
            loadingState,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=WelcomeConfigPage',
            searchReference:
                'reference=QiYKFQoMbG9hZGluZ1N0YXRlEgU3NnBqaioHEgVmYWxzZXIECAUgAVABWgxsb2FkaW5nU3RhdGViEVdlbGNvbWVDb25maWdQYWdl',
            name: 'bool',
            nullable: false,
          ),
          'photosFile': debugSerializeParam(
            photosFile,
            ParamType.FFUploadedFile,
            isList: true,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=WelcomeConfigPage',
            searchReference:
                'reference=QhsKEwoKcGhvdG9zRmlsZRIFaXBreGdyBBICCBhQAVoKcGhvdG9zRmlsZWIRV2VsY29tZUNvbmZpZ1BhZ2U=',
            name: 'FFUploadedFile',
            nullable: false,
          )
        },
        actionOutputs: {
          'isValidate': debugSerializeParam(
            isValidate,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=WelcomeConfigPage',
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
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=WelcomeConfigPage',
        searchReference:
            'reference=OhFXZWxjb21lQ29uZmlnUGFnZVABWhFXZWxjb21lQ29uZmlnUGFnZQ==',
        widgetClassName: 'WelcomeConfigPage',
      );
}
