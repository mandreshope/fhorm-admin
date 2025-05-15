// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ThemeStruct extends BaseStruct {
  ThemeStruct({
    int? id,
    String? nom,
    String? lightValue,
    String? darkValue,
    List<LinkStruct>? links,
  })  : _id = id,
        _nom = nom,
        _lightValue = lightValue,
        _darkValue = darkValue,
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

  // "nom" field.
  String? _nom;
  String get nom => _nom ?? '';
  set nom(String? val) {
    _nom = val;
    debugLog();
  }

  bool hasNom() => _nom != null;

  // "lightValue" field.
  String? _lightValue;
  String get lightValue => _lightValue ?? '';
  set lightValue(String? val) {
    _lightValue = val;
    debugLog();
  }

  bool hasLightValue() => _lightValue != null;

  // "darkValue" field.
  String? _darkValue;
  String get darkValue => _darkValue ?? '';
  set darkValue(String? val) {
    _darkValue = val;
    debugLog();
  }

  bool hasDarkValue() => _darkValue != null;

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

  static ThemeStruct fromMap(Map<String, dynamic> data) => ThemeStruct(
        id: castToType<int>(data['id']),
        nom: data['nom'] as String?,
        lightValue: data['lightValue'] as String?,
        darkValue: data['darkValue'] as String?,
        links: getStructList(
          data['links'],
          LinkStruct.fromMap,
        ),
      );

  static ThemeStruct? maybeFromMap(dynamic data) =>
      data is Map ? ThemeStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'nom': _nom,
        'lightValue': _lightValue,
        'darkValue': _darkValue,
        'links': _links?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'nom': serializeParam(
          _nom,
          ParamType.String,
        ),
        'lightValue': serializeParam(
          _lightValue,
          ParamType.String,
        ),
        'darkValue': serializeParam(
          _darkValue,
          ParamType.String,
        ),
        'links': serializeParam(
          _links,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static ThemeStruct fromSerializableMap(Map<String, dynamic> data) =>
      ThemeStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        nom: deserializeParam(
          data['nom'],
          ParamType.String,
          false,
        ),
        lightValue: deserializeParam(
          data['lightValue'],
          ParamType.String,
          false,
        ),
        darkValue: deserializeParam(
          data['darkValue'],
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
        'nom': debugSerializeParam(
          nom,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'lightValue': debugSerializeParam(
          lightValue,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'darkValue': debugSerializeParam(
          darkValue,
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
  String toString() => 'ThemeStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is ThemeStruct &&
        id == other.id &&
        nom == other.nom &&
        lightValue == other.lightValue &&
        darkValue == other.darkValue &&
        listEquality.equals(links, other.links);
  }

  @override
  int get hashCode =>
      const ListEquality().hash([id, nom, lightValue, darkValue, links]);
}

ThemeStruct createThemeStruct({
  int? id,
  String? nom,
  String? lightValue,
  String? darkValue,
}) =>
    ThemeStruct(
      id: id,
      nom: nom,
      lightValue: lightValue,
      darkValue: darkValue,
    );
