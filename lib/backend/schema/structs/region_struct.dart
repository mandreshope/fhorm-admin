// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RegionStruct extends BaseStruct {
  RegionStruct({
    int? idRegion,
    String? nomRegion,
    int? idEtablissement,
  })  : _idRegion = idRegion,
        _nomRegion = nomRegion,
        _idEtablissement = idEtablissement;

  // "idRegion" field.
  int? _idRegion;
  int get idRegion => _idRegion ?? 0;
  set idRegion(int? val) {
    _idRegion = val;
    debugLog();
  }

  void incrementIdRegion(int amount) => idRegion = idRegion + amount;

  bool hasIdRegion() => _idRegion != null;

  // "nomRegion" field.
  String? _nomRegion;
  String get nomRegion => _nomRegion ?? '';
  set nomRegion(String? val) {
    _nomRegion = val;
    debugLog();
  }

  bool hasNomRegion() => _nomRegion != null;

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

  static RegionStruct fromMap(Map<String, dynamic> data) => RegionStruct(
        idRegion: castToType<int>(data['idRegion']),
        nomRegion: data['nomRegion'] as String?,
        idEtablissement: castToType<int>(data['idEtablissement']),
      );

  static RegionStruct? maybeFromMap(dynamic data) =>
      data is Map ? RegionStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'idRegion': _idRegion,
        'nomRegion': _nomRegion,
        'idEtablissement': _idEtablissement,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'idRegion': serializeParam(
          _idRegion,
          ParamType.int,
        ),
        'nomRegion': serializeParam(
          _nomRegion,
          ParamType.String,
        ),
        'idEtablissement': serializeParam(
          _idEtablissement,
          ParamType.int,
        ),
      }.withoutNulls;

  static RegionStruct fromSerializableMap(Map<String, dynamic> data) =>
      RegionStruct(
        idRegion: deserializeParam(
          data['idRegion'],
          ParamType.int,
          false,
        ),
        nomRegion: deserializeParam(
          data['nomRegion'],
          ParamType.String,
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
        'idRegion': debugSerializeParam(
          idRegion,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
        'nomRegion': debugSerializeParam(
          nomRegion,
          ParamType.String,
          name: 'String',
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
  String toString() => 'RegionStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is RegionStruct &&
        idRegion == other.idRegion &&
        nomRegion == other.nomRegion &&
        idEtablissement == other.idEtablissement;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([idRegion, nomRegion, idEtablissement]);
}

RegionStruct createRegionStruct({
  int? idRegion,
  String? nomRegion,
  int? idEtablissement,
}) =>
    RegionStruct(
      idRegion: idRegion,
      nomRegion: nomRegion,
      idEtablissement: idEtablissement,
    );
