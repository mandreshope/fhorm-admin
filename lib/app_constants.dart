import 'package:flutter/material.dart';
import 'flutter_flow/flutter_flow_util.dart';

abstract class FFAppConstants {
  static const double borderRadius = 60.0;
  static const double pagePadding = 16.0;
  static const double dialogWidth = 100.0;
  static const String baseUrl = 'https://fohrm-dev.ethumada.com';
  static const String regionEndpoint = 'regions';
  static const String categoryEndpoint = 'categorieEtablissements';
  static const String typeCuisineEndpoint = 'typeCuisines';
  static const String typeChambreEndpoint = 'typeChambres';
  static const String prixMenuEndpoint = 'prixMenu';
  static const String prixPlatEndpoint = 'prixPlat';
  static const String promotionEndpoint = 'promotions';
  static const String etablissementEndpoint = 'etablissements';
  static const String utilisateursEndpoint = 'utilisateurs';
  static const String rolesEndpoint = 'roles';
  static const String configurationsEndpoint = 'configurations';
  static const String themesEndpoint = 'themes';
  static const String resetPasswordRequestEndpoint = 'reset-request';
  static const String resetPasswordEndpoint = 'reset-password';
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
        ),
        'regionEndpoint': debugSerializeParam(
          regionEndpoint,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=constant',
          searchReference:
              'reference=EiAKGAoOcmVnaW9uRW5kcG9pbnQSBm5hdTg5ZnICCAN6AFoOcmVnaW9uRW5kcG9pbnQ=',
          name: 'String',
          nullable: false,
        ),
        'categoryEndpoint': debugSerializeParam(
          categoryEndpoint,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=constant',
          searchReference:
              'reference=EiIKGgoQY2F0ZWdvcnlFbmRwb2ludBIGYWJzajQycgIIA3oAWhBjYXRlZ29yeUVuZHBvaW50',
          name: 'String',
          nullable: false,
        ),
        'typeCuisineEndpoint': debugSerializeParam(
          typeCuisineEndpoint,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=constant',
          searchReference:
              'reference=EiUKHQoTdHlwZUN1aXNpbmVFbmRwb2ludBIGajJrbWdzcgIIA3oAWhN0eXBlQ3Vpc2luZUVuZHBvaW50',
          name: 'String',
          nullable: false,
        ),
        'typeChambreEndpoint': debugSerializeParam(
          typeChambreEndpoint,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=constant',
          searchReference:
              'reference=EiUKHQoTdHlwZUNoYW1icmVFbmRwb2ludBIGZWVwYjllcgIIA3oAWhN0eXBlQ2hhbWJyZUVuZHBvaW50',
          name: 'String',
          nullable: false,
        ),
        'prixMenuEndpoint': debugSerializeParam(
          prixMenuEndpoint,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=constant',
          searchReference:
              'reference=EiIKGgoQcHJpeE1lbnVFbmRwb2ludBIGZDdoc202cgIIA3oAWhBwcml4TWVudUVuZHBvaW50',
          name: 'String',
          nullable: false,
        ),
        'prixPlatEndpoint': debugSerializeParam(
          prixPlatEndpoint,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=constant',
          searchReference:
              'reference=EiIKGgoQcHJpeFBsYXRFbmRwb2ludBIGZ2JmeWlmcgIIA3oAWhBwcml4UGxhdEVuZHBvaW50',
          name: 'String',
          nullable: false,
        ),
        'promotionEndpoint': debugSerializeParam(
          promotionEndpoint,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=constant',
          searchReference:
              'reference=EiMKGwoRcHJvbW90aW9uRW5kcG9pbnQSBmo1ZHo3a3ICCAN6AFoRcHJvbW90aW9uRW5kcG9pbnQ=',
          name: 'String',
          nullable: false,
        ),
        'etablissementEndpoint': debugSerializeParam(
          etablissementEndpoint,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=constant',
          searchReference:
              'reference=EicKHwoVZXRhYmxpc3NlbWVudEVuZHBvaW50EgYzcnhucXByAggDegBaFWV0YWJsaXNzZW1lbnRFbmRwb2ludA==',
          name: 'String',
          nullable: false,
        ),
        'utilisateursEndpoint': debugSerializeParam(
          utilisateursEndpoint,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=constant',
          searchReference:
              'reference=EiYKHgoUdXRpbGlzYXRldXJzRW5kcG9pbnQSBnI4YzBteHICCAN6AFoUdXRpbGlzYXRldXJzRW5kcG9pbnQ=',
          name: 'String',
          nullable: false,
        ),
        'rolesEndpoint': debugSerializeParam(
          rolesEndpoint,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=constant',
          searchReference:
              'reference=Eh8KFwoNcm9sZXNFbmRwb2ludBIGdjhvNnNjcgIIA3oAWg1yb2xlc0VuZHBvaW50',
          name: 'String',
          nullable: false,
        ),
        'configurationsEndpoint': debugSerializeParam(
          configurationsEndpoint,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=constant',
          searchReference:
              'reference=EigKIAoWY29uZmlndXJhdGlvbnNFbmRwb2ludBIGdjlib2J2cgIIA3oAWhZjb25maWd1cmF0aW9uc0VuZHBvaW50',
          name: 'String',
          nullable: false,
        ),
        'themesEndpoint': debugSerializeParam(
          themesEndpoint,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=constant',
          searchReference:
              'reference=EiAKGAoOdGhlbWVzRW5kcG9pbnQSBmx5cG12YnICCAN6AFoOdGhlbWVzRW5kcG9pbnQ=',
          name: 'String',
          nullable: false,
        ),
        'resetPasswordRequestEndpoint': debugSerializeParam(
          resetPasswordRequestEndpoint,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=constant',
          searchReference:
              'reference=Ei4KJgoccmVzZXRQYXNzd29yZFJlcXVlc3RFbmRwb2ludBIGbmthMmg2cgIIA3oAWhxyZXNldFBhc3N3b3JkUmVxdWVzdEVuZHBvaW50',
          name: 'String',
          nullable: false,
        ),
        'resetPasswordEndpoint': debugSerializeParam(
          resetPasswordEndpoint,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=constant',
          searchReference:
              'reference=EicKHwoVcmVzZXRQYXNzd29yZEVuZHBvaW50EgZoNmFpMzFyAggDegBaFXJlc2V0UGFzc3dvcmRFbmRwb2ludA==',
          name: 'String',
          nullable: false,
        )
      };
}
