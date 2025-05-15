// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PrixChambreStruct extends BaseStruct {
  PrixChambreStruct({
    int? id,
    int? idPrixChambre,
    double? montantMin,
    double? montantMax,
    double? montantMoyen,
  })  : _id = id,
        _idPrixChambre = idPrixChambre,
        _montantMin = montantMin,
        _montantMax = montantMax,
        _montantMoyen = montantMoyen;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) {
    _id = val;
    debugLog();
  }

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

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

  // "montantMin" field.
  double? _montantMin;
  double get montantMin => _montantMin ?? 0.0;
  set montantMin(double? val) {
    _montantMin = val;
    debugLog();
  }

  void incrementMontantMin(double amount) => montantMin = montantMin + amount;

  bool hasMontantMin() => _montantMin != null;

  // "montantMax" field.
  double? _montantMax;
  double get montantMax => _montantMax ?? 0.0;
  set montantMax(double? val) {
    _montantMax = val;
    debugLog();
  }

  void incrementMontantMax(double amount) => montantMax = montantMax + amount;

  bool hasMontantMax() => _montantMax != null;

  // "montantMoyen" field.
  double? _montantMoyen;
  double get montantMoyen => _montantMoyen ?? 0.0;
  set montantMoyen(double? val) {
    _montantMoyen = val;
    debugLog();
  }

  void incrementMontantMoyen(double amount) =>
      montantMoyen = montantMoyen + amount;

  bool hasMontantMoyen() => _montantMoyen != null;

  static PrixChambreStruct fromMap(Map<String, dynamic> data) =>
      PrixChambreStruct(
        id: castToType<int>(data['id']),
        idPrixChambre: castToType<int>(data['idPrixChambre']),
        montantMin: castToType<double>(data['montantMin']),
        montantMax: castToType<double>(data['montantMax']),
        montantMoyen: castToType<double>(data['montantMoyen']),
      );

  static PrixChambreStruct? maybeFromMap(dynamic data) => data is Map
      ? PrixChambreStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'idPrixChambre': _idPrixChambre,
        'montantMin': _montantMin,
        'montantMax': _montantMax,
        'montantMoyen': _montantMoyen,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'idPrixChambre': serializeParam(
          _idPrixChambre,
          ParamType.int,
        ),
        'montantMin': serializeParam(
          _montantMin,
          ParamType.double,
        ),
        'montantMax': serializeParam(
          _montantMax,
          ParamType.double,
        ),
        'montantMoyen': serializeParam(
          _montantMoyen,
          ParamType.double,
        ),
      }.withoutNulls;

  static PrixChambreStruct fromSerializableMap(Map<String, dynamic> data) =>
      PrixChambreStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        idPrixChambre: deserializeParam(
          data['idPrixChambre'],
          ParamType.int,
          false,
        ),
        montantMin: deserializeParam(
          data['montantMin'],
          ParamType.double,
          false,
        ),
        montantMax: deserializeParam(
          data['montantMax'],
          ParamType.double,
          false,
        ),
        montantMoyen: deserializeParam(
          data['montantMoyen'],
          ParamType.double,
          false,
        ),
      );
  @override
  Map<String, DebugDataField> toDebugSerializableMap() => {
        'id': debugSerializeParam(
          id,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
        'idPrixChambre': debugSerializeParam(
          idPrixChambre,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
        'montantMin': debugSerializeParam(
          montantMin,
          ParamType.double,
          name: 'double',
          nullable: false,
        ),
        'montantMax': debugSerializeParam(
          montantMax,
          ParamType.double,
          name: 'double',
          nullable: false,
        ),
        'montantMoyen': debugSerializeParam(
          montantMoyen,
          ParamType.double,
          name: 'double',
          nullable: false,
        ),
      };

  @override
  String toString() => 'PrixChambreStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PrixChambreStruct &&
        id == other.id &&
        idPrixChambre == other.idPrixChambre &&
        montantMin == other.montantMin &&
        montantMax == other.montantMax &&
        montantMoyen == other.montantMoyen;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([id, idPrixChambre, montantMin, montantMax, montantMoyen]);
}

PrixChambreStruct createPrixChambreStruct({
  int? id,
  int? idPrixChambre,
  double? montantMin,
  double? montantMax,
  double? montantMoyen,
}) =>
    PrixChambreStruct(
      id: id,
      idPrixChambre: idPrixChambre,
      montantMin: montantMin,
      montantMax: montantMax,
      montantMoyen: montantMoyen,
    );
