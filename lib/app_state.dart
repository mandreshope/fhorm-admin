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
