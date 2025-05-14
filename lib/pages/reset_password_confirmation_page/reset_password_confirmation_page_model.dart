import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/components/alert_dialog_component/alert_dialog_component_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'reset_password_confirmation_page_widget.dart'
    show ResetPasswordConfirmationPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ResetPasswordConfirmationPageModel
    extends FlutterFlowModel<ResetPasswordConfirmationPageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for emailAddress widget.
  FocusNode? emailAddressFocusNode;
  TextEditingController? emailAddressTextController;
  String? Function(BuildContext, String?)? emailAddressTextControllerValidator;
  String? _emailAddressTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Le nom d\'utilisateur est requis';
    }

    return null;
  }

  // State field(s) for PasswordAddress widget.
  FocusNode? passwordAddressFocusNode;
  TextEditingController? passwordAddressTextController;
  String? Function(BuildContext, String?)?
      passwordAddressTextControllerValidator;
  // State field(s) for CPasswordAddress widget.
  FocusNode? cPasswordAddressFocusNode;
  TextEditingController? cPasswordAddressTextController;
  String? Function(BuildContext, String?)?
      cPasswordAddressTextControllerValidator;
  // Stores action output result for [Validate Form] action in Button widget.
  bool? _isValidated;
  set isValidated(bool? value) {
    _isValidated = value;
    debugLogWidgetClass(this);
  }

  bool? get isValidated => _isValidated;

  // Stores action output result for [Custom Action - checkInternetConnexionAction] action in Button widget.
  bool? _hasConnexion;
  set hasConnexion(bool? value) {
    _hasConnexion = value;
    debugLogWidgetClass(this);
  }

  bool? get hasConnexion => _hasConnexion;

  // Stores action output result for [Backend Call - API (login)] action in Button widget.
  ApiCallResponse? _apiResultxor;
  set apiResultxor(ApiCallResponse? value) {
    _apiResultxor = value;
    debugLogWidgetClass(this);
  }

  ApiCallResponse? get apiResultxor => _apiResultxor;

  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {
    emailAddressTextControllerValidator = _emailAddressTextControllerValidator;

    debugLogWidgetClass(this);
  }

  @override
  void dispose() {
    emailAddressFocusNode?.dispose();
    emailAddressTextController?.dispose();

    passwordAddressFocusNode?.dispose();
    passwordAddressTextController?.dispose();

    cPasswordAddressFocusNode?.dispose();
    cPasswordAddressTextController?.dispose();
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        widgetStates: {
          'emailAddressText': debugSerializeParam(
            emailAddressTextController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ResetPasswordConfirmationPage',
            name: 'String',
            nullable: true,
          ),
          'passwordAddressText': debugSerializeParam(
            passwordAddressTextController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ResetPasswordConfirmationPage',
            name: 'String',
            nullable: true,
          ),
          'cPasswordAddressText': debugSerializeParam(
            cPasswordAddressTextController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ResetPasswordConfirmationPage',
            name: 'String',
            nullable: true,
          )
        },
        actionOutputs: {
          'isValidated': debugSerializeParam(
            isValidated,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ResetPasswordConfirmationPage',
            name: 'bool',
            nullable: true,
          ),
          'hasConnexion': debugSerializeParam(
            hasConnexion,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ResetPasswordConfirmationPage',
            name: 'bool',
            nullable: true,
          ),
          'apiResultxor': debugSerializeParam(
            apiResultxor,
            ParamType.ApiResponse,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ResetPasswordConfirmationPage',
            name: 'ApiCallResponse',
            nullable: true,
          )
        },
        generatorVariables: debugGeneratorVariables,
        backendQueries: debugBackendQueries,
        componentStates: {
          ...widgetBuilderComponents.map(
            (key, value) => MapEntry(
              key,
              value.toWidgetClassDebugData(),
            ),
          ),
        }.withoutNulls,
        link:
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=ResetPasswordConfirmationPage',
        searchReference:
            'reference=Oh1SZXNldFBhc3N3b3JkQ29uZmlybWF0aW9uUGFnZVABWh1SZXNldFBhc3N3b3JkQ29uZmlybWF0aW9uUGFnZQ==',
        widgetClassName: 'ResetPasswordConfirmationPage',
      );
}
