// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RegionStruct extends BaseStruct {
  RegionStruct({
    int? id,
    int? idRegion,
    String? nomRegion,
    List<LinkStruct>? links,
  })  : _id = id,
        _idRegion = idRegion,
        _nomRegion = nomRegion,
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

  static RegionStruct fromMap(Map<String, dynamic> data) => RegionStruct(
        id: castToType<int>(data['id']),
        idRegion: castToType<int>(data['idRegion']),
        nomRegion: data['nomRegion'] as String?,
        links: getStructList(
          data['links'],
          LinkStruct.fromMap,
        ),
      );

  static RegionStruct? maybeFromMap(dynamic data) =>
      data is Map ? RegionStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'idRegion': _idRegion,
        'nomRegion': _nomRegion,
        'links': _links?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'idRegion': serializeParam(
          _idRegion,
          ParamType.int,
        ),
        'nomRegion': serializeParam(
          _nomRegion,
          ParamType.String,
        ),
        'links': serializeParam(
          _links,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static RegionStruct fromSerializableMap(Map<String, dynamic> data) =>
      RegionStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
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
        'links': debugSerializeParam(
          _links,
          ParamType.DataStruct,
          isList: true,
          name: 'Link',
          nullable: false,
        ),
      };

  @override
  String toString() => 'RegionStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is RegionStruct &&
        id == other.id &&
        idRegion == other.idRegion &&
        nomRegion == other.nomRegion &&
        listEquality.equals(links, other.links);
  }

  @override
  int get hashCode =>
      const ListEquality().hash([id, idRegion, nomRegion, links]);
}

RegionStruct createRegionStruct({
  int? id,
  int? idRegion,
  String? nomRegion,
}) =>
    RegionStruct(
      id: id,
      idRegion: idRegion,
      nomRegion: nomRegion,
    );
