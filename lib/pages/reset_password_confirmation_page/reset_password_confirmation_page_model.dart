import '/components/primary_button/primary_button_widget.dart';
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
  // State field(s) for PasswordAddress widget.
  FocusNode? passwordAddressFocusNode;
  TextEditingController? passwordAddressTextController;
  late bool passwordAddressVisibility;
  String? Function(BuildContext, String?)?
      passwordAddressTextControllerValidator;
  String? _passwordAddressTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Mot de passe is required';
    }

    if (val.length < 8) {
      return 'Requires at least 8 characters.';
    }

    return null;
  }

  // State field(s) for CPasswordAddress widget.
  FocusNode? cPasswordAddressFocusNode;
  TextEditingController? cPasswordAddressTextController;
  late bool cPasswordAddressVisibility;
  String? Function(BuildContext, String?)?
      cPasswordAddressTextControllerValidator;
  // Model for PrimaryButton component.
  late PrimaryButtonModel primaryButtonModel;
  // Stores action output result for [Validate Form] action in PrimaryButton widget.
  bool? isValidated;

  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {
    passwordAddressVisibility = false;
    passwordAddressTextControllerValidator =
        _passwordAddressTextControllerValidator;
    cPasswordAddressVisibility = false;
    primaryButtonModel = createModel(context, () => PrimaryButtonModel());

    debugLogWidgetClass(this);
  }

  @override
  void dispose() {
    passwordAddressFocusNode?.dispose();
    passwordAddressTextController?.dispose();

    cPasswordAddressFocusNode?.dispose();
    cPasswordAddressTextController?.dispose();

    primaryButtonModel.dispose();
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        widgetParameters: {
          'user': debugSerializeParam(
            widget?.user,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ResetPasswordConfirmationPage',
            searchReference:
                'reference=ShYKDgoEdXNlchIGbXpwazJvcgQIAyAAUAFaBHVzZXI=',
            name: 'String',
            nullable: true,
          )
        }.withoutNulls,
        widgetStates: {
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
          )
        },
        generatorVariables: debugGeneratorVariables,
        backendQueries: debugBackendQueries,
        componentStates: {
          'primaryButtonModel (PrimaryButton)':
              primaryButtonModel?.toWidgetClassDebugData(),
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
