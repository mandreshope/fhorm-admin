// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CategorieEtablissementStruct extends BaseStruct {
  CategorieEtablissementStruct({
    int? idCategorieEtablissement,
    String? nomCategorie,
    String? descriptionCategorie,
    int? idEtablissement,
  })  : _idCategorieEtablissement = idCategorieEtablissement,
        _nomCategorie = nomCategorie,
        _descriptionCategorie = descriptionCategorie,
        _idEtablissement = idEtablissement;

  // "idCategorieEtablissement" field.
  int? _idCategorieEtablissement;
  int get idCategorieEtablissement => _idCategorieEtablissement ?? 0;
  set idCategorieEtablissement(int? val) {
    _idCategorieEtablissement = val;
    debugLog();
  }

  void incrementIdCategorieEtablissement(int amount) =>
      idCategorieEtablissement = idCategorieEtablissement + amount;

  bool hasIdCategorieEtablissement() => _idCategorieEtablissement != null;

  // "nomCategorie" field.
  String? _nomCategorie;
  String get nomCategorie => _nomCategorie ?? '';
  set nomCategorie(String? val) {
    _nomCategorie = val;
    debugLog();
  }

  bool hasNomCategorie() => _nomCategorie != null;

  // "descriptionCategorie" field.
  String? _descriptionCategorie;
  String get descriptionCategorie => _descriptionCategorie ?? '';
  set descriptionCategorie(String? val) {
    _descriptionCategorie = val;
    debugLog();
  }

  bool hasDescriptionCategorie() => _descriptionCategorie != null;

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

  static CategorieEtablissementStruct fromMap(Map<String, dynamic> data) =>
      CategorieEtablissementStruct(
        idCategorieEtablissement:
            castToType<int>(data['idCategorieEtablissement']),
        nomCategorie: data['nomCategorie'] as String?,
        descriptionCategorie: data['descriptionCategorie'] as String?,
        idEtablissement: castToType<int>(data['idEtablissement']),
      );

  static CategorieEtablissementStruct? maybeFromMap(dynamic data) => data is Map
      ? CategorieEtablissementStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'idCategorieEtablissement': _idCategorieEtablissement,
        'nomCategorie': _nomCategorie,
        'descriptionCategorie': _descriptionCategorie,
        'idEtablissement': _idEtablissement,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'idCategorieEtablissement': serializeParam(
          _idCategorieEtablissement,
          ParamType.int,
        ),
        'nomCategorie': serializeParam(
          _nomCategorie,
          ParamType.String,
        ),
        'descriptionCategorie': serializeParam(
          _descriptionCategorie,
          ParamType.String,
        ),
        'idEtablissement': serializeParam(
          _idEtablissement,
          ParamType.int,
        ),
      }.withoutNulls;

  static CategorieEtablissementStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      CategorieEtablissementStruct(
        idCategorieEtablissement: deserializeParam(
          data['idCategorieEtablissement'],
          ParamType.int,
          false,
        ),
        nomCategorie: deserializeParam(
          data['nomCategorie'],
          ParamType.String,
          false,
        ),
        descriptionCategorie: deserializeParam(
          data['descriptionCategorie'],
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
        'idCategorieEtablissement': debugSerializeParam(
          idCategorieEtablissement,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
        'nomCategorie': debugSerializeParam(
          nomCategorie,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'descriptionCategorie': debugSerializeParam(
          descriptionCategorie,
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
  String toString() => 'CategorieEtablissementStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CategorieEtablissementStruct &&
        idCategorieEtablissement == other.idCategorieEtablissement &&
        nomCategorie == other.nomCategorie &&
        descriptionCategorie == other.descriptionCategorie &&
        idEtablissement == other.idEtablissement;
  }

  @override
  int get hashCode => const ListEquality().hash([
        idCategorieEtablissement,
        nomCategorie,
        descriptionCategorie,
        idEtablissement
      ]);
}

CategorieEtablissementStruct createCategorieEtablissementStruct({
  int? idCategorieEtablissement,
  String? nomCategorie,
  String? descriptionCategorie,
  int? idEtablissement,
}) =>
    CategorieEtablissementStruct(
      idCategorieEtablissement: idCategorieEtablissement,
      nomCategorie: nomCategorie,
      descriptionCategorie: descriptionCategorie,
      idEtablissement: idEtablissement,
    );
