// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RegionStruct extends BaseStruct {
  RegionStruct({
    String? nomRegion,
    List<LinkStruct>? links,
  })  : _nomRegion = nomRegion,
        _links = links != null ? LoggableList(links) : null;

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
        nomRegion: data['nomRegion'] as String?,
        links: getStructList(
          data['links'],
          LinkStruct.fromMap,
        ),
      );

  static RegionStruct? maybeFromMap(dynamic data) =>
      data is Map ? RegionStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'nomRegion': _nomRegion,
        'links': _links?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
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
        nomRegion == other.nomRegion &&
        listEquality.equals(links, other.links);
  }

  @override
  int get hashCode => const ListEquality().hash([nomRegion, links]);
}

RegionStruct createRegionStruct({
  String? nomRegion,
}) =>
    RegionStruct(
      nomRegion: nomRegion,
    );
