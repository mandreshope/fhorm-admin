import 'package:flutter/material.dart';
import 'flutter_flow/flutter_flow_util.dart';

abstract class FFAppConstants {
  static const double borderRadius = 60.0;
  static const double pagePadding = 16.0;
  static const double dialogWidth = 100.0;
  static const String baseUrl = 'http://fohrm-dev.ethumada.com';
  static Map<String, DebugDataField> toDebugSerializableMap() => {
        'borderRadius': debugSerializeParam(
          borderRadius,
          ParamType.double,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=constant',
          searchReference:
              'reference=Eh4KFgoMYm9yZGVyUmFkaXVzEgYxYzk0cTlyAggCegBaDGJvcmRlclJhZGl1cw==',
          name: 'double',
          nullable: false,
        ),
        'pagePadding': debugSerializeParam(
          pagePadding,
          ParamType.double,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=constant',
          searchReference:
              'reference=Eh0KFQoLcGFnZVBhZGRpbmcSBjRid3FianICCAJ6AFoLcGFnZVBhZGRpbmc=',
          name: 'double',
          nullable: false,
        ),
        'dialogWidth': debugSerializeParam(
          dialogWidth,
          ParamType.double,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=constant',
          searchReference:
              'reference=Eh0KFQoLZGlhbG9nV2lkdGgSBnk5MmlwM3ICCAJ6AFoLZGlhbG9nV2lkdGg=',
          name: 'double',
          nullable: false,
        ),
        'baseUrl': debugSerializeParam(
          baseUrl,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=constant',
          searchReference:
              'reference=EhkKEQoHYmFzZVVybBIGaTB5ZmdhcgIIA3oAWgdiYXNlVXJs',
          name: 'String',
          nullable: false,
        )
      };
}
