import '/backend/schema/structs/index.dart';
import '/components/boolean_field_component/boolean_field_component_widget.dart';
import '/components/label_form/label_form_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/night_mode_button/night_mode_button_widget.dart';
import '/components/password_text_field_component/password_text_field_component_widget.dart';
import '/components/primary_button/primary_button_widget.dart';
import '/components/secondary_button/secondary_button_widget.dart';
import '/components/text_field_component/text_field_component_widget.dart';
import '/components/user_profile_component/user_profile_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'profile_page_widget.dart' show ProfilePageWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProfilePageModel extends FlutterFlowModel<ProfilePageWidget> {
  ///  Local state fields for this page.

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

  bool _loadingState = false;
  set loadingState(bool value) {
    _loadingState = value;
    debugLogWidgetClass(this);
  }

  bool get loadingState => _loadingState;

  UtilisateurStruct? _userState;
  set userState(UtilisateurStruct? value) {
    _userState = value;
    debugLogWidgetClass(this);
  }

  UtilisateurStruct? get userState =>
      _userState?..logger = () => debugLogWidgetClass(this);
  void updateUserStateStruct(Function(UtilisateurStruct) updateFn) {
    updateFn(userState ??= UtilisateurStruct());
    debugLogWidgetClass(this);
  }

  FFUploadedFile? _photoLogoFile;
  set photoLogoFile(FFUploadedFile? value) {
    _photoLogoFile = value;
    debugLogWidgetClass(this);
  }

  FFUploadedFile? get photoLogoFile => _photoLogoFile;

  bool _photoProfilLoadingState = false;
  set photoProfilLoadingState(bool value) {
    _photoProfilLoadingState = value;
    debugLogWidgetClass(this);
  }

  bool get photoProfilLoadingState => _photoProfilLoadingState;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for NavBar component.
  late NavBarModel navBarModel;
  // Model for NightModeButton component.
  late NightModeButtonModel nightModeButtonModel;
  // Model for UserProfileComponent component.
  late UserProfileComponentModel userProfileComponentModel;
  // Model for CancelSecondaryButton.
  late SecondaryButtonModel cancelSecondaryButtonModel;
  // Model for PrimaryButton component.
  late PrimaryButtonModel primaryButtonModel;
  // Stores action output result for [Validate Form] action in PrimaryButton widget.
  bool? isValidate;
  // Model for UsernameTextFieldComponent.
  late TextFieldComponentModel usernameTextFieldComponentModel;
  // Model for NomTextFieldComponent.
  late TextFieldComponentModel nomTextFieldComponentModel;
  // Model for PrenomTextFieldComponent.
  late TextFieldComponentModel prenomTextFieldComponentModel;
  // Model for EmailTextFieldComponent.
  late TextFieldComponentModel emailTextFieldComponentModel;
  // Model for LabelForm component.
  late LabelFormModel labelFormModel1;
  DateTime? datePicked;
  // Model for ActifBooleanFieldComponent.
  late BooleanFieldComponentModel actifBooleanFieldComponentModel;
  // Model for PasswordTextFieldComponent component.
  late PasswordTextFieldComponentModel passwordTextFieldComponentModel;
  // Model for CPasswordTextFieldComponent.
  late PasswordTextFieldComponentModel cPasswordTextFieldComponentModel;
  // Model for LabelForm component.
  late LabelFormModel labelFormModel2;

  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());
    nightModeButtonModel = createModel(context, () => NightModeButtonModel());
    userProfileComponentModel =
        createModel(context, () => UserProfileComponentModel());
    cancelSecondaryButtonModel =
        createModel(context, () => SecondaryButtonModel());
    primaryButtonModel = createModel(context, () => PrimaryButtonModel());
    usernameTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    nomTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    prenomTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    emailTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    labelFormModel1 = createModel(context, () => LabelFormModel());
    actifBooleanFieldComponentModel =
        createModel(context, () => BooleanFieldComponentModel());
    passwordTextFieldComponentModel =
        createModel(context, () => PasswordTextFieldComponentModel());
    cPasswordTextFieldComponentModel =
        createModel(context, () => PasswordTextFieldComponentModel());
    labelFormModel2 = createModel(context, () => LabelFormModel());
    usernameTextFieldComponentModel.textControllerValidator =
        _formTextFieldValidator1;
    nomTextFieldComponentModel.textControllerValidator =
        _formTextFieldValidator2;
    prenomTextFieldComponentModel.textControllerValidator =
        _formTextFieldValidator3;
    emailTextFieldComponentModel.textControllerValidator =
        _formTextFieldValidator4;

    debugLogWidgetClass(this);
  }

  @override
  void dispose() {
    navBarModel.dispose();
    nightModeButtonModel.dispose();
    userProfileComponentModel.dispose();
    cancelSecondaryButtonModel.dispose();
    primaryButtonModel.dispose();
    usernameTextFieldComponentModel.dispose();
    nomTextFieldComponentModel.dispose();
    prenomTextFieldComponentModel.dispose();
    emailTextFieldComponentModel.dispose();
    labelFormModel1.dispose();
    actifBooleanFieldComponentModel.dispose();
    passwordTextFieldComponentModel.dispose();
    cPasswordTextFieldComponentModel.dispose();
    labelFormModel2.dispose();
  }

  /// Additional helper methods.

  String? _formTextFieldValidator1(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ce champ est obligatoire';
    }

    if (!RegExp(kTextValidatorUsernameRegex).hasMatch(val)) {
      return 'Ce champ est un format invalide';
    }
    return null;
  }

  String? _formTextFieldValidator2(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ce champ est obligatoire';
    }

    if (!RegExp('^[A-Za-zÀ-ÖØ-öø-ÿ\' -]{2,50}\$').hasMatch(val)) {
      return 'Ce champ est un format invalide';
    }
    return null;
  }

  String? _formTextFieldValidator3(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ce champ est obligatoire';
    }

    if (!RegExp('^[A-Za-zÀ-ÖØ-öø-ÿ\' -]{2,50}\$').hasMatch(val)) {
      return 'Ce champ est un format invalide';
    }
    return null;
  }

  String? _formTextFieldValidator4(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ce champ est obligatoire';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Ce champ est un format invalide';
    }
    return null;
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        localStates: {
          'rolesState': debugSerializeParam(
            rolesState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ProfilePage',
            searchReference:
                'reference=Qi4KEwoKcm9sZXNTdGF0ZRIFeHV1NDNyFwgUKhMSEQoIUm9sZVBhZ2USBWN3bXlmUAFaCnJvbGVzU3RhdGViC1Byb2ZpbGVQYWdl',
            name: 'RolePage',
            nullable: true,
          ),
          'roleSelectedState': debugSerializeParam(
            roleSelectedState,
            ParamType.int,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ProfilePage',
            searchReference:
                'reference=QiAKGgoRcm9sZVNlbGVjdGVkU3RhdGUSBThyb2R3cgIIAVABWhFyb2xlU2VsZWN0ZWRTdGF0ZWILUHJvZmlsZVBhZ2U=',
            name: 'int',
            nullable: true,
          ),
          'birthdateSelectedState': debugSerializeParam(
            birthdateSelectedState,
            ParamType.DateTime,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ProfilePage',
            searchReference:
                'reference=QicKHwoWYmlydGhkYXRlU2VsZWN0ZWRTdGF0ZRIFaGR1ZmFyBAgIIAFQAVoWYmlydGhkYXRlU2VsZWN0ZWRTdGF0ZWILUHJvZmlsZVBhZ2U=',
            name: 'DateTime',
            nullable: true,
          ),
          'loadingState': debugSerializeParam(
            loadingState,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ProfilePage',
            searchReference:
                'reference=QiYKFQoMbG9hZGluZ1N0YXRlEgVycXRjNCoHEgVmYWxzZXIECAUgAVABWgxsb2FkaW5nU3RhdGViC1Byb2ZpbGVQYWdl',
            name: 'bool',
            nullable: false,
          ),
          'userState': debugSerializeParam(
            userState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ProfilePage',
            searchReference:
                'reference=QjAKEgoJdXNlclN0YXRlEgU2OXJvd3IaCBQqFhIUCgtVdGlsaXNhdGV1chIFbTJqMnVQAVoJdXNlclN0YXRlYgtQcm9maWxlUGFnZQ==',
            name: 'Utilisateur',
            nullable: true,
          ),
          'photoLogoFile': debugSerializeParam(
            photoLogoFile,
            ParamType.FFUploadedFile,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ProfilePage',
            searchReference:
                'reference=QhwKFgoNcGhvdG9Mb2dvRmlsZRIFaXVmajZyAggYUAFaDXBob3RvTG9nb0ZpbGViC1Byb2ZpbGVQYWdl',
            name: 'FFUploadedFile',
            nullable: true,
          ),
          'photoProfilLoadingState': debugSerializeParam(
            photoProfilLoadingState,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ProfilePage',
            searchReference:
                'reference=QjEKIAoXcGhvdG9Qcm9maWxMb2FkaW5nU3RhdGUSBWNmcnVuKgcSBWZhbHNlcgQIBSABUAFaF3Bob3RvUHJvZmlsTG9hZGluZ1N0YXRlYgtQcm9maWxlUGFnZQ==',
            name: 'bool',
            nullable: false,
          )
        },
        actionOutputs: {
          'isValidate': debugSerializeParam(
            isValidate,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ProfilePage',
            name: 'bool',
            nullable: true,
          )
        },
        generatorVariables: debugGeneratorVariables,
        backendQueries: debugBackendQueries,
        componentStates: {
          'navBarModel (NavBar)': navBarModel?.toWidgetClassDebugData(),
          'nightModeButtonModel (NightModeButton)':
              nightModeButtonModel?.toWidgetClassDebugData(),
          'userProfileComponentModel (UserProfileComponent)':
              userProfileComponentModel?.toWidgetClassDebugData(),
          'cancelSecondaryButtonModel (CancelSecondaryButton)':
              cancelSecondaryButtonModel?.toWidgetClassDebugData(),
          'primaryButtonModel (PrimaryButton)':
              primaryButtonModel?.toWidgetClassDebugData(),
          'usernameTextFieldComponentModel (UsernameTextFieldComponent)':
              usernameTextFieldComponentModel?.toWidgetClassDebugData(),
          'nomTextFieldComponentModel (NomTextFieldComponent)':
              nomTextFieldComponentModel?.toWidgetClassDebugData(),
          'prenomTextFieldComponentModel (PrenomTextFieldComponent)':
              prenomTextFieldComponentModel?.toWidgetClassDebugData(),
          'emailTextFieldComponentModel (EmailTextFieldComponent)':
              emailTextFieldComponentModel?.toWidgetClassDebugData(),
          'labelFormModel1 (LabelForm)':
              labelFormModel1?.toWidgetClassDebugData(),
          'actifBooleanFieldComponentModel (ActifBooleanFieldComponent)':
              actifBooleanFieldComponentModel?.toWidgetClassDebugData(),
          'passwordTextFieldComponentModel (PasswordTextFieldComponent)':
              passwordTextFieldComponentModel?.toWidgetClassDebugData(),
          'cPasswordTextFieldComponentModel (CPasswordTextFieldComponent)':
              cPasswordTextFieldComponentModel?.toWidgetClassDebugData(),
          'labelFormModel2 (LabelForm)':
              labelFormModel2?.toWidgetClassDebugData(),
          ...widgetBuilderComponents.map(
            (key, value) => MapEntry(
              key,
              value.toWidgetClassDebugData(),
            ),
          ),
        }.withoutNulls,
        link:
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=ProfilePage',
        searchReference: 'reference=OgtQcm9maWxlUGFnZVABWgtQcm9maWxlUGFnZQ==',
        widgetClassName: 'ProfilePage',
      );
}
