// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PrixMenusStruct extends BaseStruct {
  PrixMenusStruct({
    int? idPrixMenu,
    String? typePrix,
    double? montantAriary,
    int? idEtablissement,
  })  : _idPrixMenu = idPrixMenu,
        _typePrix = typePrix,
        _montantAriary = montantAriary,
        _idEtablissement = idEtablissement;

  // "idPrixMenu" field.
  int? _idPrixMenu;
  int get idPrixMenu => _idPrixMenu ?? 0;
  set idPrixMenu(int? val) {
    _idPrixMenu = val;
    debugLog();
  }

  void incrementIdPrixMenu(int amount) => idPrixMenu = idPrixMenu + amount;

  bool hasIdPrixMenu() => _idPrixMenu != null;

  // "typePrix" field.
  String? _typePrix;
  String get typePrix => _typePrix ?? '';
  set typePrix(String? val) {
    _typePrix = val;
    debugLog();
  }

  bool hasTypePrix() => _typePrix != null;

  // "montantAriary" field.
  double? _montantAriary;
  double get montantAriary => _montantAriary ?? 0.0;
  set montantAriary(double? val) {
    _montantAriary = val;
    debugLog();
  }

  void incrementMontantAriary(double amount) =>
      montantAriary = montantAriary + amount;

  bool hasMontantAriary() => _montantAriary != null;

  // "idEtablissement" field.
  int? _idEtablissement;
  int get idEtablissement => _idEtablissement ?? 0;
  set idEtablissement(int? val) {
    _idEtablissement = val;
    debugLog();
  }

  void incrementIdEtablissement(int amount) =>
      idEtablissement = idEtablissement + amount;

  bool hasIdEtablissement() => _idEtablissement != null;

  static PrixMenusStruct fromMap(Map<String, dynamic> data) => PrixMenusStruct(
        idPrixMenu: castToType<int>(data['idPrixMenu']),
        typePrix: data['typePrix'] as String?,
        montantAriary: castToType<double>(data['montantAriary']),
        idEtablissement: castToType<int>(data['idEtablissement']),
      );

  static PrixMenusStruct? maybeFromMap(dynamic data) => data is Map
      ? PrixMenusStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'idPrixMenu': _idPrixMenu,
        'typePrix': _typePrix,
        'montantAriary': _montantAriary,
        'idEtablissement': _idEtablissement,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'idPrixMenu': serializeParam(
          _idPrixMenu,
          ParamType.int,
        ),
        'typePrix': serializeParam(
          _typePrix,
          ParamType.String,
        ),
        'montantAriary': serializeParam(
          _montantAriary,
          ParamType.double,
        ),
        'idEtablissement': serializeParam(
          _idEtablissement,
          ParamType.int,
        ),
      }.withoutNulls;

  static PrixMenusStruct fromSerializableMap(Map<String, dynamic> data) =>
      PrixMenusStruct(
        idPrixMenu: deserializeParam(
          data['idPrixMenu'],
          ParamType.int,
          false,
        ),
        typePrix: deserializeParam(
          data['typePrix'],
          ParamType.String,
          false,
        ),
        montantAriary: deserializeParam(
          data['montantAriary'],
          ParamType.double,
          false,
        ),
        idEtablissement: deserializeParam(
          data['idEtablissement'],
          ParamType.int,
          false,
        ),
      );
  @override
  Map<String, DebugDataField> toDebugSerializableMap() => {
        'idPrixMenu': debugSerializeParam(
          idPrixMenu,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
        'typePrix': debugSerializeParam(
          typePrix,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'montantAriary': debugSerializeParam(
          montantAriary,
          ParamType.double,
          name: 'double',
          nullable: false,
        ),
        'idEtablissement': debugSerializeParam(
          idEtablissement,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
      };

  @override
  String toString() => 'PrixMenusStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PrixMenusStruct &&
        idPrixMenu == other.idPrixMenu &&
        typePrix == other.typePrix &&
        montantAriary == other.montantAriary &&
        idEtablissement == other.idEtablissement;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([idPrixMenu, typePrix, montantAriary, idEtablissement]);
}

PrixMenusStruct createPrixMenusStruct({
  int? idPrixMenu,
  String? typePrix,
  double? montantAriary,
  int? idEtablissement,
}) =>
    PrixMenusStruct(
      idPrixMenu: idPrixMenu,
      typePrix: typePrix,
      montantAriary: montantAriary,
      idEtablissement: idEtablissement,
    );
