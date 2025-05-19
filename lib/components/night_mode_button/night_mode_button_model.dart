import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:math';
import '/actions/actions.dart' as action_blocks;
import '/custom_code/actions/index.dart' as actions;
import 'night_mode_button_widget.dart' show NightModeButtonWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class NightModeButtonModel extends FlutterFlowModel<NightModeButtonWidget> {
  ///  Local state fields for this component.

  Color _primaryColor = Color(4282215346);
  set primaryColor(Color value) {
    _primaryColor = value;
    debugLogWidgetClass(this);
  }

  Color get primaryColor => _primaryColor;

  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        localStates: {
          'primaryColor': debugSerializeParam(
            primaryColor,
            ParamType.Color,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=NightModeButton',
            searchReference:
                'reference=Qh0KFQoMcHJpbWFyeUNvbG9yEgU1OWdtOXIECBYgAVAAWgxwcmltYXJ5Q29sb3JiD05pZ2h0TW9kZUJ1dHRvbg==',
            name: 'Color',
            nullable: false,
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
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=NightModeButton',
        searchReference:
            'reference=Og9OaWdodE1vZGVCdXR0b25QAFoPTmlnaHRNb2RlQnV0dG9u',
        widgetClassName: 'NightModeButton',
      );
}
