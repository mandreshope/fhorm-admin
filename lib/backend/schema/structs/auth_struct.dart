// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AuthStruct extends BaseStruct {
  AuthStruct({
    String? token,
    String? refreshToken,
    int? id,
    String? nomUtilisateur,
    String? email,
    String? role,
    String? imageProfil,
  })  : _token = token,
        _refreshToken = refreshToken,
        _id = id,
        _nomUtilisateur = nomUtilisateur,
        _email = email,
        _role = role,
        _imageProfil = imageProfil;

  // "token" field.
  String? _token;
  String get token => _token ?? '';
  set token(String? val) {
    _token = val;
    debugLog();
  }

  bool hasToken() => _token != null;

  // "refreshToken" field.
  String? _refreshToken;
  String get refreshToken => _refreshToken ?? '';
  set refreshToken(String? val) {
    _refreshToken = val;
    debugLog();
  }

  bool hasRefreshToken() => _refreshToken != null;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) {
    _id = val;
    debugLog();
  }

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "nomUtilisateur" field.
  String? _nomUtilisateur;
  String get nomUtilisateur => _nomUtilisateur ?? '';
  set nomUtilisateur(String? val) {
    _nomUtilisateur = val;
    debugLog();
  }

  bool hasNomUtilisateur() => _nomUtilisateur != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  set email(String? val) {
    _email = val;
    debugLog();
  }

  bool hasEmail() => _email != null;

  // "role" field.
  String? _role;
  String get role => _role ?? '';
  set role(String? val) {
    _role = val;
    debugLog();
  }

  bool hasRole() => _role != null;

  // "imageProfil" field.
  String? _imageProfil;
  String get imageProfil => _imageProfil ?? '';
  set imageProfil(String? val) {
    _imageProfil = val;
    debugLog();
  }

  bool hasImageProfil() => _imageProfil != null;

  static AuthStruct fromMap(Map<String, dynamic> data) => AuthStruct(
        token: data['token'] as String?,
        refreshToken: data['refreshToken'] as String?,
        id: castToType<int>(data['id']),
        nomUtilisateur: data['nomUtilisateur'] as String?,
        email: data['email'] as String?,
        role: data['role'] as String?,
        imageProfil: data['imageProfil'] as String?,
      );

  static AuthStruct? maybeFromMap(dynamic data) =>
      data is Map ? AuthStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'token': _token,
        'refreshToken': _refreshToken,
        'id': _id,
        'nomUtilisateur': _nomUtilisateur,
        'email': _email,
        'role': _role,
        'imageProfil': _imageProfil,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'token': serializeParam(
          _token,
          ParamType.String,
        ),
        'refreshToken': serializeParam(
          _refreshToken,
          ParamType.String,
        ),
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'nomUtilisateur': serializeParam(
          _nomUtilisateur,
          ParamType.String,
        ),
        'email': serializeParam(
          _email,
          ParamType.String,
        ),
        'role': serializeParam(
          _role,
          ParamType.String,
        ),
        'imageProfil': serializeParam(
          _imageProfil,
          ParamType.String,
        ),
      }.withoutNulls;

  static AuthStruct fromSerializableMap(Map<String, dynamic> data) =>
      AuthStruct(
        token: deserializeParam(
          data['token'],
          ParamType.String,
          false,
        ),
        refreshToken: deserializeParam(
          data['refreshToken'],
          ParamType.String,
          false,
        ),
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        nomUtilisateur: deserializeParam(
          data['nomUtilisateur'],
          ParamType.String,
          false,
        ),
        email: deserializeParam(
          data['email'],
          ParamType.String,
          false,
        ),
        role: deserializeParam(
          data['role'],
          ParamType.String,
          false,
        ),
        imageProfil: deserializeParam(
          data['imageProfil'],
          ParamType.String,
          false,
        ),
      );
  @override
  Map<String, DebugDataField> toDebugSerializableMap() => {
        'token': debugSerializeParam(
          token,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'refreshToken': debugSerializeParam(
          refreshToken,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'id': debugSerializeParam(
          id,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
        'nomUtilisateur': debugSerializeParam(
          nomUtilisateur,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'email': debugSerializeParam(
          email,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'role': debugSerializeParam(
          role,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'imageProfil': debugSerializeParam(
          imageProfil,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
      };

  @override
  String toString() => 'AuthStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is AuthStruct &&
        token == other.token &&
        refreshToken == other.refreshToken &&
        id == other.id &&
        nomUtilisateur == other.nomUtilisateur &&
        email == other.email &&
        role == other.role &&
        imageProfil == other.imageProfil;
  }

  @override
  int get hashCode => const ListEquality().hash(
      [token, refreshToken, id, nomUtilisateur, email, role, imageProfil]);
}

AuthStruct createAuthStruct({
  String? token,
  String? refreshToken,
  int? id,
  String? nomUtilisateur,
  String? email,
  String? role,
  String? imageProfil,
}) =>
    AuthStruct(
      token: token,
      refreshToken: refreshToken,
      id: id,
      nomUtilisateur: nomUtilisateur,
      email: email,
      role: role,
      imageProfil: imageProfil,
    );
