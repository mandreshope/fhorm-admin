import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import '/backend/api_requests/api_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      if (prefs.containsKey('ff_user')) {
        try {
          final serializedData = prefs.getString('ff_user') ?? '{}';
          _user = AuthStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _token = prefs.getString('ff_token') ?? _token;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_configuration')) {
        try {
          final serializedData = prefs.getString('ff_configuration') ?? '{}';
          _configuration = ConfigurationStruct.fromSerializableMap(
              jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _primaryColor =
          _colorFromIntValue(prefs.getInt('ff_primaryColor')) ?? _primaryColor;
    });
    _safeInit(() {
      _secondaryColor = _colorFromIntValue(prefs.getInt('ff_secondaryColor')) ??
          _secondaryColor;
    });
    _safeInit(() {
      _navBarColor =
          _colorFromIntValue(prefs.getInt('ff_navBarColor')) ?? _navBarColor;
    });
    _safeInit(() {
      _sortEtablissementByName = prefs.getBool('ff_sortEtablissementByName') ??
          _sortEtablissementByName;
    });
    _safeInit(() {
      _sortUsersByName =
          prefs.getBool('ff_sortUsersByName') ?? _sortUsersByName;
    });
    _safeInit(() {
      _refreshToken = prefs.getString('ff_refreshToken') ?? _refreshToken;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  AuthStruct _user = AuthStruct();
  AuthStruct get user => _user?..logger = () => debugLogAppState(this);
  set user(AuthStruct value) {
    _user = value;
    prefs.setString('ff_user', value.serialize());
    debugLogAppState(this);
  }

  void updateUserStruct(Function(AuthStruct) updateFn) {
    updateFn(_user);
    prefs.setString('ff_user', _user.serialize());
    debugLogAppState(this);
  }

  String _token = '';
  String get token => _token;
  set token(String value) {
    _token = value;
    prefs.setString('ff_token', value);
    debugLogAppState(this);
  }

  ConfigurationStruct _configuration = ConfigurationStruct();
  ConfigurationStruct get configuration =>
      _configuration?..logger = () => debugLogAppState(this);
  set configuration(ConfigurationStruct value) {
    _configuration = value;
    prefs.setString('ff_configuration', value.serialize());
    debugLogAppState(this);
  }

  void updateConfigurationStruct(Function(ConfigurationStruct) updateFn) {
    updateFn(_configuration);
    prefs.setString('ff_configuration', _configuration.serialize());
    debugLogAppState(this);
  }

  Color _primaryColor = Color(4282215346);
  Color get primaryColor => _primaryColor;
  set primaryColor(Color value) {
    _primaryColor = value;
    prefs.setInt('ff_primaryColor', value.value);
    debugLogAppState(this);
  }

  Color _secondaryColor = Color(4294550580);
  Color get secondaryColor => _secondaryColor;
  set secondaryColor(Color value) {
    _secondaryColor = value;
    prefs.setInt('ff_secondaryColor', value.value);
    debugLogAppState(this);
  }

  Color _navBarColor = Color(4293653503);
  Color get navBarColor => _navBarColor;
  set navBarColor(Color value) {
    _navBarColor = value;
    prefs.setInt('ff_navBarColor', value.value);
    debugLogAppState(this);
  }

  bool _sortEtablissementByName = false;
  bool get sortEtablissementByName => _sortEtablissementByName;
  set sortEtablissementByName(bool value) {
    _sortEtablissementByName = value;
    prefs.setBool('ff_sortEtablissementByName', value);
    debugLogAppState(this);
  }

  bool _sortUsersByName = false;
  bool get sortUsersByName => _sortUsersByName;
  set sortUsersByName(bool value) {
    _sortUsersByName = value;
    prefs.setBool('ff_sortUsersByName', value);
    debugLogAppState(this);
  }

  String _refreshToken = '';
  String get refreshToken => _refreshToken;
  set refreshToken(String value) {
    _refreshToken = value;
    prefs.setString('ff_refreshToken', value);
    debugLogAppState(this);
  }

  Map<String, DebugDataField> toDebugSerializableMap() => {
        'user': debugSerializeParam(
          user,
          ParamType.DataStruct,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=state',
          searchReference:
              'reference=CikKEAoEdXNlchIIZ3pjNmJxZmVyEwgUKg8SDQoEQXV0aBIFeG5vMmV6AFoEdXNlcg==',
          name: 'Auth',
          nullable: false,
        ),
        'token': debugSerializeParam(
          token,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=state',
          searchReference:
              'reference=ChkKEQoFdG9rZW4SCGc1dXBsem5scgIIA3oAWgV0b2tlbg==',
          name: 'String',
          nullable: false,
        ),
        'configuration': debugSerializeParam(
          configuration,
          ParamType.DataStruct,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=state',
          searchReference:
              'reference=CjsKGQoNY29uZmlndXJhdGlvbhIIeTNhZDlsbTJyHAgUKhgSFgoNQ29uZmlndXJhdGlvbhIFNWF3eG96AFoNY29uZmlndXJhdGlvbg==',
          name: 'Configuration',
          nullable: false,
        ),
        'primaryColor': debugSerializeParam(
          primaryColor,
          ParamType.Color,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=state',
          searchReference:
              'reference=CiAKGAoMcHJpbWFyeUNvbG9yEgh2YnJ6OHQwdHICCBZ6AFoMcHJpbWFyeUNvbG9y',
          name: 'Color',
          nullable: false,
        ),
        'secondaryColor': debugSerializeParam(
          secondaryColor,
          ParamType.Color,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=state',
          searchReference:
              'reference=CiIKGgoOc2Vjb25kYXJ5Q29sb3ISCHA2c2JsNHYwcgIIFnoAWg5zZWNvbmRhcnlDb2xvcg==',
          name: 'Color',
          nullable: false,
        ),
        'navBarColor': debugSerializeParam(
          navBarColor,
          ParamType.Color,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=state',
          searchReference:
              'reference=Ch8KFwoLbmF2QmFyQ29sb3ISCDZuNDJkbmozcgIIFnoAWgtuYXZCYXJDb2xvcg==',
          name: 'Color',
          nullable: false,
        ),
        'sortEtablissementByName': debugSerializeParam(
          sortEtablissementByName,
          ParamType.bool,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=state',
          searchReference:
              'reference=CisKIwoXc29ydEV0YWJsaXNzZW1lbnRCeU5hbWUSCDFsaG9mcmI0cgIIBXoAWhdzb3J0RXRhYmxpc3NlbWVudEJ5TmFtZQ==',
          name: 'bool',
          nullable: false,
        ),
        'sortUsersByName': debugSerializeParam(
          sortUsersByName,
          ParamType.bool,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=state',
          searchReference:
              'reference=CiMKGwoPc29ydFVzZXJzQnlOYW1lEghvMXk0eDBzbnICCAV6AFoPc29ydFVzZXJzQnlOYW1l',
          name: 'bool',
          nullable: false,
        ),
        'refreshToken': debugSerializeParam(
          refreshToken,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=appValues&appValuesTab=state',
          searchReference:
              'reference=CiAKGAoMcmVmcmVzaFRva2VuEghtM2hydTlhY3ICCAN6AFoMcmVmcmVzaFRva2Vu',
          name: 'String',
          nullable: false,
        )
      };
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

Color? _colorFromIntValue(int? val) {
  if (val == null) {
    return null;
  }
  return Color(val);
}
