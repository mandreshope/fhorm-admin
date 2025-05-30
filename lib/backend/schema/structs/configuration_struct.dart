// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ConfigurationStruct extends BaseStruct {
  ConfigurationStruct({
    int? id,
    String? nom,
    String? description,
    String? logo,
    List<ThemeStruct>? themes,
    List<LinkStruct>? links,
    String? texteBienvenue,
    String? imagesBienvenue,
  })  : _id = id,
        _nom = nom,
        _description = description,
        _logo = logo,
        _themes = themes != null ? LoggableList(themes) : null,
        _links = links != null ? LoggableList(links) : null,
        _texteBienvenue = texteBienvenue,
        _imagesBienvenue = imagesBienvenue;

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

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) {
    _description = val;
    debugLog();
  }

  bool hasDescription() => _description != null;

  // "logo" field.
  String? _logo;
  String get logo => _logo ?? '';
  set logo(String? val) {
    _logo = val;
    debugLog();
  }

  bool hasLogo() => _logo != null;

  // "themes" field.
  LoggableList<ThemeStruct>? _themes;
  List<ThemeStruct> get themes =>
      (_themes ?? LoggableList(const []))..logger = logger;
  set themes(List<ThemeStruct>? val) {
    if (val != null) {
      _themes = LoggableList(val);
    } else {
      _themes = null;
    }
    debugLog();
  }

  void updateThemes(Function(List<ThemeStruct>) updateFn) {
    updateFn(_themes ??= LoggableList([]));
    debugLog();
  }

  bool hasThemes() => _themes != null;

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

  // "texteBienvenue" field.
  String? _texteBienvenue;
  String get texteBienvenue => _texteBienvenue ?? '';
  set texteBienvenue(String? val) {
    _texteBienvenue = val;
    debugLog();
  }

  bool hasTexteBienvenue() => _texteBienvenue != null;

  // "imagesBienvenue" field.
  String? _imagesBienvenue;
  String get imagesBienvenue => _imagesBienvenue ?? '';
  set imagesBienvenue(String? val) {
    _imagesBienvenue = val;
    debugLog();
  }

  bool hasImagesBienvenue() => _imagesBienvenue != null;

  static ConfigurationStruct fromMap(Map<String, dynamic> data) =>
      ConfigurationStruct(
        id: castToType<int>(data['id']),
        nom: data['nom'] as String?,
        description: data['description'] as String?,
        logo: data['logo'] as String?,
        themes: getStructList(
          data['themes'],
          ThemeStruct.fromMap,
        ),
        links: getStructList(
          data['links'],
          LinkStruct.fromMap,
        ),
        texteBienvenue: data['texteBienvenue'] as String?,
        imagesBienvenue: data['imagesBienvenue'] as String?,
      );

  static ConfigurationStruct? maybeFromMap(dynamic data) => data is Map
      ? ConfigurationStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'nom': _nom,
        'description': _description,
        'logo': _logo,
        'themes': _themes?.map((e) => e.toMap()).toList(),
        'links': _links?.map((e) => e.toMap()).toList(),
        'texteBienvenue': _texteBienvenue,
        'imagesBienvenue': _imagesBienvenue,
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
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'logo': serializeParam(
          _logo,
          ParamType.String,
        ),
        'themes': serializeParam(
          _themes,
          ParamType.DataStruct,
          isList: true,
        ),
        'links': serializeParam(
          _links,
          ParamType.DataStruct,
          isList: true,
        ),
        'texteBienvenue': serializeParam(
          _texteBienvenue,
          ParamType.String,
        ),
        'imagesBienvenue': serializeParam(
          _imagesBienvenue,
          ParamType.String,
        ),
      }.withoutNulls;

  static ConfigurationStruct fromSerializableMap(Map<String, dynamic> data) =>
      ConfigurationStruct(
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
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        logo: deserializeParam(
          data['logo'],
          ParamType.String,
          false,
        ),
        themes: deserializeStructParam<ThemeStruct>(
          data['themes'],
          ParamType.DataStruct,
          true,
          structBuilder: ThemeStruct.fromSerializableMap,
        ),
        links: deserializeStructParam<LinkStruct>(
          data['links'],
          ParamType.DataStruct,
          true,
          structBuilder: LinkStruct.fromSerializableMap,
        ),
        texteBienvenue: deserializeParam(
          data['texteBienvenue'],
          ParamType.String,
          false,
        ),
        imagesBienvenue: deserializeParam(
          data['imagesBienvenue'],
          ParamType.String,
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
        'nom': debugSerializeParam(
          nom,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'description': debugSerializeParam(
          description,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'logo': debugSerializeParam(
          logo,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'themes': debugSerializeParam(
          _themes,
          ParamType.DataStruct,
          isList: true,
          name: 'Theme',
          nullable: false,
        ),
        'links': debugSerializeParam(
          _links,
          ParamType.DataStruct,
          isList: true,
          name: 'Link',
          nullable: false,
        ),
        'texteBienvenue': debugSerializeParam(
          texteBienvenue,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'imagesBienvenue': debugSerializeParam(
          imagesBienvenue,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
      };

  @override
  String toString() => 'ConfigurationStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is ConfigurationStruct &&
        id == other.id &&
        nom == other.nom &&
        description == other.description &&
        logo == other.logo &&
        listEquality.equals(themes, other.themes) &&
        listEquality.equals(links, other.links) &&
        texteBienvenue == other.texteBienvenue &&
        imagesBienvenue == other.imagesBienvenue;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        nom,
        description,
        logo,
        themes,
        links,
        texteBienvenue,
        imagesBienvenue
      ]);
}

ConfigurationStruct createConfigurationStruct({
  int? id,
  String? nom,
  String? description,
  String? logo,
  String? texteBienvenue,
  String? imagesBienvenue,
}) =>
    ConfigurationStruct(
      id: id,
      nom: nom,
      description: description,
      logo: logo,
      texteBienvenue: texteBienvenue,
      imagesBienvenue: imagesBienvenue,
    );
