// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TypesCuisineStruct extends BaseStruct {
  TypesCuisineStruct({
    int? idTypeCuisine,
    String? nomTypeCuisine,
    int? idEtablissement,
  })  : _idTypeCuisine = idTypeCuisine,
        _nomTypeCuisine = nomTypeCuisine,
        _idEtablissement = idEtablissement;

  // "idTypeCuisine" field.
  int? _idTypeCuisine;
  int get idTypeCuisine => _idTypeCuisine ?? 0;
  set idTypeCuisine(int? val) {
    _idTypeCuisine = val;
    debugLog();
  }

  void incrementIdTypeCuisine(int amount) =>
      idTypeCuisine = idTypeCuisine + amount;

  bool hasIdTypeCuisine() => _idTypeCuisine != null;

  // "nomTypeCuisine" field.
  String? _nomTypeCuisine;
  String get nomTypeCuisine => _nomTypeCuisine ?? '';
  set nomTypeCuisine(String? val) {
    _nomTypeCuisine = val;
    debugLog();
  }

  bool hasNomTypeCuisine() => _nomTypeCuisine != null;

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

  static TypesCuisineStruct fromMap(Map<String, dynamic> data) =>
      TypesCuisineStruct(
        idTypeCuisine: castToType<int>(data['idTypeCuisine']),
        nomTypeCuisine: data['nomTypeCuisine'] as String?,
        idEtablissement: castToType<int>(data['idEtablissement']),
      );

  static TypesCuisineStruct? maybeFromMap(dynamic data) => data is Map
      ? TypesCuisineStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'idTypeCuisine': _idTypeCuisine,
        'nomTypeCuisine': _nomTypeCuisine,
        'idEtablissement': _idEtablissement,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'idTypeCuisine': serializeParam(
          _idTypeCuisine,
          ParamType.int,
        ),
        'nomTypeCuisine': serializeParam(
          _nomTypeCuisine,
          ParamType.String,
        ),
        'idEtablissement': serializeParam(
          _idEtablissement,
          ParamType.int,
        ),
      }.withoutNulls;

  static TypesCuisineStruct fromSerializableMap(Map<String, dynamic> data) =>
      TypesCuisineStruct(
        idTypeCuisine: deserializeParam(
          data['idTypeCuisine'],
          ParamType.int,
          false,
        ),
        nomTypeCuisine: deserializeParam(
          data['nomTypeCuisine'],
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
        'idTypeCuisine': debugSerializeParam(
          idTypeCuisine,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
        'nomTypeCuisine': debugSerializeParam(
          nomTypeCuisine,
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
  String toString() => 'TypesCuisineStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TypesCuisineStruct &&
        idTypeCuisine == other.idTypeCuisine &&
        nomTypeCuisine == other.nomTypeCuisine &&
        idEtablissement == other.idEtablissement;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([idTypeCuisine, nomTypeCuisine, idEtablissement]);
}

TypesCuisineStruct createTypesCuisineStruct({
  int? idTypeCuisine,
  String? nomTypeCuisine,
  int? idEtablissement,
}) =>
    TypesCuisineStruct(
      idTypeCuisine: idTypeCuisine,
      nomTypeCuisine: nomTypeCuisine,
      idEtablissement: idEtablissement,
    );
