// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PrixChambresStruct extends BaseStruct {
  PrixChambresStruct({
    int? idPrixChambre,
    String? typePrix,
    double? montantAriary,
    int? idTypeChambre,
    int? idEtablissement,
  })  : _idPrixChambre = idPrixChambre,
        _typePrix = typePrix,
        _montantAriary = montantAriary,
        _idTypeChambre = idTypeChambre,
        _idEtablissement = idEtablissement;

  // "idPrixChambre" field.
  int? _idPrixChambre;
  int get idPrixChambre => _idPrixChambre ?? 0;
  set idPrixChambre(int? val) {
    _idPrixChambre = val;
    debugLog();
  }

  void incrementIdPrixChambre(int amount) =>
      idPrixChambre = idPrixChambre + amount;

  bool hasIdPrixChambre() => _idPrixChambre != null;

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

  // "idTypeChambre" field.
  int? _idTypeChambre;
  int get idTypeChambre => _idTypeChambre ?? 0;
  set idTypeChambre(int? val) {
    _idTypeChambre = val;
    debugLog();
  }

  void incrementIdTypeChambre(int amount) =>
      idTypeChambre = idTypeChambre + amount;

  bool hasIdTypeChambre() => _idTypeChambre != null;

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

  static PrixChambresStruct fromMap(Map<String, dynamic> data) =>
      PrixChambresStruct(
        idPrixChambre: castToType<int>(data['idPrixChambre']),
        typePrix: data['typePrix'] as String?,
        montantAriary: castToType<double>(data['montantAriary']),
        idTypeChambre: castToType<int>(data['idTypeChambre']),
        idEtablissement: castToType<int>(data['idEtablissement']),
      );

  static PrixChambresStruct? maybeFromMap(dynamic data) => data is Map
      ? PrixChambresStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'idPrixChambre': _idPrixChambre,
        'typePrix': _typePrix,
        'montantAriary': _montantAriary,
        'idTypeChambre': _idTypeChambre,
        'idEtablissement': _idEtablissement,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'idPrixChambre': serializeParam(
          _idPrixChambre,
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
        'idTypeChambre': serializeParam(
          _idTypeChambre,
          ParamType.int,
        ),
        'idEtablissement': serializeParam(
          _idEtablissement,
          ParamType.int,
        ),
      }.withoutNulls;

  static PrixChambresStruct fromSerializableMap(Map<String, dynamic> data) =>
      PrixChambresStruct(
        idPrixChambre: deserializeParam(
          data['idPrixChambre'],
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
        idTypeChambre: deserializeParam(
          data['idTypeChambre'],
          ParamType.int,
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
        'idPrixChambre': debugSerializeParam(
          idPrixChambre,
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
        'idTypeChambre': debugSerializeParam(
          idTypeChambre,
          ParamType.int,
          name: 'int',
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
  String toString() => 'PrixChambresStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PrixChambresStruct &&
        idPrixChambre == other.idPrixChambre &&
        typePrix == other.typePrix &&
        montantAriary == other.montantAriary &&
        idTypeChambre == other.idTypeChambre &&
        idEtablissement == other.idEtablissement;
  }

  @override
  int get hashCode => const ListEquality().hash(
      [idPrixChambre, typePrix, montantAriary, idTypeChambre, idEtablissement]);
}

PrixChambresStruct createPrixChambresStruct({
  int? idPrixChambre,
  String? typePrix,
  double? montantAriary,
  int? idTypeChambre,
  int? idEtablissement,
}) =>
    PrixChambresStruct(
      idPrixChambre: idPrixChambre,
      typePrix: typePrix,
      montantAriary: montantAriary,
      idTypeChambre: idTypeChambre,
      idEtablissement: idEtablissement,
    );
