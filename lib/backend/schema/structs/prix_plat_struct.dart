// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PrixPlatStruct extends BaseStruct {
  PrixPlatStruct({
    int? idPrixPlat,
    String? typePrix,
    double? montantAriary,
    int? idEtablissement,
  })  : _idPrixPlat = idPrixPlat,
        _typePrix = typePrix,
        _montantAriary = montantAriary,
        _idEtablissement = idEtablissement;

  // "idPrixPlat" field.
  int? _idPrixPlat;
  int get idPrixPlat => _idPrixPlat ?? 0;
  set idPrixPlat(int? val) {
    _idPrixPlat = val;
    debugLog();
  }

  void incrementIdPrixPlat(int amount) => idPrixPlat = idPrixPlat + amount;

  bool hasIdPrixPlat() => _idPrixPlat != null;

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

  static PrixPlatStruct fromMap(Map<String, dynamic> data) => PrixPlatStruct(
        idPrixPlat: castToType<int>(data['idPrixPlat']),
        typePrix: data['typePrix'] as String?,
        montantAriary: castToType<double>(data['montantAriary']),
        idEtablissement: castToType<int>(data['idEtablissement']),
      );

  static PrixPlatStruct? maybeFromMap(dynamic data) =>
      data is Map ? PrixPlatStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'idPrixPlat': _idPrixPlat,
        'typePrix': _typePrix,
        'montantAriary': _montantAriary,
        'idEtablissement': _idEtablissement,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'idPrixPlat': serializeParam(
          _idPrixPlat,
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

  static PrixPlatStruct fromSerializableMap(Map<String, dynamic> data) =>
      PrixPlatStruct(
        idPrixPlat: deserializeParam(
          data['idPrixPlat'],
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
        'idPrixPlat': debugSerializeParam(
          idPrixPlat,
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
  String toString() => 'PrixPlatStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PrixPlatStruct &&
        idPrixPlat == other.idPrixPlat &&
        typePrix == other.typePrix &&
        montantAriary == other.montantAriary &&
        idEtablissement == other.idEtablissement;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([idPrixPlat, typePrix, montantAriary, idEtablissement]);
}

PrixPlatStruct createPrixPlatStruct({
  int? idPrixPlat,
  String? typePrix,
  double? montantAriary,
  int? idEtablissement,
}) =>
    PrixPlatStruct(
      idPrixPlat: idPrixPlat,
      typePrix: typePrix,
      montantAriary: montantAriary,
      idEtablissement: idEtablissement,
    );
