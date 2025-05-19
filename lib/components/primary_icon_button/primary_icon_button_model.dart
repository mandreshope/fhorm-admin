import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import 'primary_icon_button_widget.dart' show PrimaryIconButtonWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PrimaryIconButtonModel extends FlutterFlowModel<PrimaryIconButtonWidget> {
  ///  Local state fields for this component.

  Color? _primaryColor = Color(4282215346);
  set primaryColor(Color? value) {
    _primaryColor = value;
    debugLogWidgetClass(this);
  }

  Color? get primaryColor => _primaryColor;

  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        widgetParameters: {
          'text': debugSerializeParam(
            widget?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=PrimaryIconButton',
            searchReference:
                'reference=ShYKDgoEdGV4dBIGa2lxcmxzcgQIAyABUABaBHRleHQ=',
            name: 'String',
            nullable: true,
          ),
          'icon': debugSerializeParam(
            widget?.icon,
            ParamType.Widget,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=PrimaryIconButton',
            searchReference:
                'reference=ShoKDgoEaWNvbhIGbzkybDdhcggICyAAKgIwAlAAWgRpY29u',
            name: 'Widget',
            nullable: true,
          ),
          'onTap': debugSerializeParam(
            widget?.onTap,
            ParamType.Action,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=PrimaryIconButton',
            searchReference:
                'reference=ShcKDwoFb25UYXASBmhxNnhsYXIECBUgAFAAWgVvblRhcA==',
            name: 'Future Function()',
            nullable: true,
          )
        }.withoutNulls,
        localStates: {
          'primaryColor': debugSerializeParam(
            primaryColor,
            ParamType.Color,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=PrimaryIconButton',
            searchReference:
                'reference=QhsKFQoMcHJpbWFyeUNvbG9yEgVrb3Z0dnICCBZQAFoMcHJpbWFyeUNvbG9yYhFQcmltYXJ5SWNvbkJ1dHRvbg==',
            name: 'Color',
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
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=PrimaryIconButton',
        searchReference:
            'reference=OhFQcmltYXJ5SWNvbkJ1dHRvblAAWhFQcmltYXJ5SWNvbkJ1dHRvbg==',
        widgetClassName: 'PrimaryIconButton',
      );
}
