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
import 'themes_page_widget.dart' show ThemesPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ThemesPageModel extends FlutterFlowModel<ThemesPageWidget> {
  ///  Local state fields for this page.

  FFUploadedFile? _photoLogoFile;
  set photoLogoFile(FFUploadedFile? value) {
    _photoLogoFile = value;
    debugLogWidgetClass(this);
  }

  FFUploadedFile? get photoLogoFile => _photoLogoFile;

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

  late LoggableList<FFUploadedFile> _photosEmpty = LoggableList([]);
  set photosEmpty(List<FFUploadedFile> value) {
    if (value != null) {
      _photosEmpty = LoggableList(value);
    }

    debugLogWidgetClass(this);
  }

  List<FFUploadedFile> get photosEmpty =>
      _photosEmpty?..logger = () => debugLogWidgetClass(this);
  void addToPhotosEmpty(FFUploadedFile item) => photosEmpty.add(item);
  void removeFromPhotosEmpty(FFUploadedFile item) => photosEmpty.remove(item);
  void removeAtIndexFromPhotosEmpty(int index) => photosEmpty.removeAt(index);
  void insertAtIndexInPhotosEmpty(int index, FFUploadedFile item) =>
      photosEmpty.insert(index, item);
  void updatePhotosEmptyAtIndex(int index, Function(FFUploadedFile) updateFn) =>
      photosEmpty[index] = updateFn(photosEmpty[index]);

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
  // Model for NomAppTextFieldComponent.
  late TextFieldComponentModel nomAppTextFieldComponentModel;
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
    nomAppTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    descriptionTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    nomAppTextFieldComponentModel.textControllerValidator =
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
    nomAppTextFieldComponentModel.dispose();
    descriptionTextFieldComponentModel.dispose();
  }

  /// Additional helper methods.

  String? _formTextFieldValidator1(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ce champ est obligatoire';
    }

    return null;
  }

  String? _formTextFieldValidator2(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ce champ est obligatoire';
    }

    return null;
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        localStates: {
          'photoLogoFile': debugSerializeParam(
            photoLogoFile,
            ParamType.FFUploadedFile,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ThemesPage',
            searchReference:
                'reference=QhwKFgoNcGhvdG9Mb2dvRmlsZRIFODEzaWJyAggYUAFaDXBob3RvTG9nb0ZpbGViClRoZW1lc1BhZ2U=',
            name: 'FFUploadedFile',
            nullable: true,
          ),
          'configState': debugSerializeParam(
            configState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ThemesPage',
            searchReference:
                'reference=QjQKFAoLY29uZmlnU3RhdGUSBXlqeHNxchwIFCoYEhYKDUNvbmZpZ3VyYXRpb24SBTVhd3hvUAFaC2NvbmZpZ1N0YXRlYgpUaGVtZXNQYWdl',
            name: 'Configuration',
            nullable: true,
          ),
          'loadingState': debugSerializeParam(
            loadingState,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ThemesPage',
            searchReference:
                'reference=QiYKFQoMbG9hZGluZ1N0YXRlEgU3NnBqaioHEgVmYWxzZXIECAUgAVABWgxsb2FkaW5nU3RhdGViClRoZW1lc1BhZ2U=',
            name: 'bool',
            nullable: false,
          ),
          'photosEmpty': debugSerializeParam(
            photosEmpty,
            ParamType.FFUploadedFile,
            isList: true,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ThemesPage',
            searchReference:
                'reference=QhwKFAoLcGhvdG9zRW1wdHkSBTVpOHF4cgQSAggYUAFaC3Bob3Rvc0VtcHR5YgpUaGVtZXNQYWdl',
            name: 'FFUploadedFile',
            nullable: false,
          )
        },
        actionOutputs: {
          'isValidate': debugSerializeParam(
            isValidate,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ThemesPage',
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
          'nomAppTextFieldComponentModel (NomAppTextFieldComponent)':
              nomAppTextFieldComponentModel?.toWidgetClassDebugData(),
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
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=ThemesPage',
        searchReference: 'reference=OgpUaGVtZXNQYWdlUAFaClRoZW1lc1BhZ2U=',
        widgetClassName: 'ThemesPage',
      );
}
