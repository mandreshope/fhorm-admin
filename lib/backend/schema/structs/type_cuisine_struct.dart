// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TypeCuisineStruct extends BaseStruct {
  TypeCuisineStruct({
    int? id,
    int? idTypeCuisine,
    String? nomTypeCuisine,
    int? idEtablissement,
    List<LinkStruct>? links,
  })  : _id = id,
        _idTypeCuisine = idTypeCuisine,
        _nomTypeCuisine = nomTypeCuisine,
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

  static TypeCuisineStruct fromMap(Map<String, dynamic> data) =>
      TypeCuisineStruct(
        id: castToType<int>(data['id']),
        idTypeCuisine: castToType<int>(data['idTypeCuisine']),
        nomTypeCuisine: data['nomTypeCuisine'] as String?,
        idEtablissement: castToType<int>(data['idEtablissement']),
        links: getStructList(
          data['links'],
          LinkStruct.fromMap,
        ),
      );

  static TypeCuisineStruct? maybeFromMap(dynamic data) => data is Map
      ? TypeCuisineStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'idTypeCuisine': _idTypeCuisine,
        'nomTypeCuisine': _nomTypeCuisine,
        'idEtablissement': _idEtablissement,
        'links': _links?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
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
        'links': serializeParam(
          _links,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static TypeCuisineStruct fromSerializableMap(Map<String, dynamic> data) =>
      TypeCuisineStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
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
        'links': debugSerializeParam(
          _links,
          ParamType.DataStruct,
          isList: true,
          name: 'Link',
          nullable: false,
        ),
      };

  @override
  String toString() => 'TypeCuisineStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is TypeCuisineStruct &&
        id == other.id &&
        idTypeCuisine == other.idTypeCuisine &&
        nomTypeCuisine == other.nomTypeCuisine &&
        idEtablissement == other.idEtablissement &&
        listEquality.equals(links, other.links);
  }

  @override
  int get hashCode => const ListEquality()
      .hash([id, idTypeCuisine, nomTypeCuisine, idEtablissement, links]);
}

TypeCuisineStruct createTypeCuisineStruct({
  int? id,
  int? idTypeCuisine,
  String? nomTypeCuisine,
  int? idEtablissement,
}) =>
    TypeCuisineStruct(
      id: id,
      idTypeCuisine: idTypeCuisine,
      nomTypeCuisine: nomTypeCuisine,
      idEtablissement: idEtablissement,
    );
