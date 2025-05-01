// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CategorieEtablissementStruct extends BaseStruct {
  CategorieEtablissementStruct({
    int? id,
    int? idCategorieEtablissement,
    String? nomCategorie,
    String? descriptionCategorie,
    int? idEtablissement,
    List<LinkStruct>? links,
  })  : _id = id,
        _idCategorieEtablissement = idCategorieEtablissement,
        _nomCategorie = nomCategorie,
        _descriptionCategorie = descriptionCategorie,
        _idEtablissement = idEtablissement,
        _links = links != null ? LoggableList(links) : null;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) {
    _id = val;
    debugLog();
  }

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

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

  // "links" field.
  LoggableList<LinkStruct>? _links;
  List<LinkStruct> get links =>
      (_links ?? LoggableList(const []))..logger = logger;
  set links(List<LinkStruct>? val) {
    if (val != null) {
      _links = LoggableList(val);
    } else {
      _links = null;
    }
    debugLog();
  }

  void updateLinks(Function(List<LinkStruct>) updateFn) {
    updateFn(_links ??= LoggableList([]));
    debugLog();
  }

  bool hasLinks() => _links != null;

  static CategorieEtablissementStruct fromMap(Map<String, dynamic> data) =>
      CategorieEtablissementStruct(
        id: castToType<int>(data['id']),
        idCategorieEtablissement:
            castToType<int>(data['idCategorieEtablissement']),
        nomCategorie: data['nomCategorie'] as String?,
        descriptionCategorie: data['descriptionCategorie'] as String?,
        idEtablissement: castToType<int>(data['idEtablissement']),
        links: getStructList(
          data['links'],
          LinkStruct.fromMap,
        ),
      );

  static CategorieEtablissementStruct? maybeFromMap(dynamic data) => data is Map
      ? CategorieEtablissementStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'idCategorieEtablissement': _idCategorieEtablissement,
        'nomCategorie': _nomCategorie,
        'descriptionCategorie': _descriptionCategorie,
        'idEtablissement': _idEtablissement,
        'links': _links?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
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
        'links': serializeParam(
          _links,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static CategorieEtablissementStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      CategorieEtablissementStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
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
        links: deserializeStructParam<LinkStruct>(
          data['links'],
          ParamType.DataStruct,
          true,
          structBuilder: LinkStruct.fromSerializableMap,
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
        'links': debugSerializeParam(
          _links,
          ParamType.DataStruct,
          isList: true,
          name: 'Link',
          nullable: false,
        ),
      };

  @override
  String toString() => 'CategorieEtablissementStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is CategorieEtablissementStruct &&
        id == other.id &&
        idCategorieEtablissement == other.idCategorieEtablissement &&
        nomCategorie == other.nomCategorie &&
        descriptionCategorie == other.descriptionCategorie &&
        idEtablissement == other.idEtablissement &&
        listEquality.equals(links, other.links);
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        idCategorieEtablissement,
        nomCategorie,
        descriptionCategorie,
        idEtablissement,
        links
      ]);
}

CategorieEtablissementStruct createCategorieEtablissementStruct({
  int? id,
  int? idCategorieEtablissement,
  String? nomCategorie,
  String? descriptionCategorie,
  int? idEtablissement,
}) =>
    CategorieEtablissementStruct(
      id: id,
      idCategorieEtablissement: idCategorieEtablissement,
      nomCategorie: nomCategorie,
      descriptionCategorie: descriptionCategorie,
      idEtablissement: idEtablissement,
    );
