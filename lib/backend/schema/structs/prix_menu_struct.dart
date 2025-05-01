// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PrixMenuStruct extends BaseStruct {
  PrixMenuStruct({
    int? id,
    int? idPrixMenu,
    String? typePrix,
    double? montantAriary,
    int? idEtablissement,
    List<LinkStruct>? links,
  })  : _id = id,
        _idPrixMenu = idPrixMenu,
        _typePrix = typePrix,
        _montantAriary = montantAriary,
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

  // "idPrixMenu" field.
  int? _idPrixMenu;
  int get idPrixMenu => _idPrixMenu ?? 0;
  set idPrixMenu(int? val) {
    _idPrixMenu = val;
    debugLog();
  }

  void incrementIdPrixMenu(int amount) => idPrixMenu = idPrixMenu + amount;

  bool hasIdPrixMenu() => _idPrixMenu != null;

  // "typePrix" field.
  String? _typePrix;
  String get typePrix => _typePrix ?? '';
  set typePrix(String? val) {
    _typePrix = val;
    debugLog();
  }

  bool hasTypePrix() => _typePrix != null;

  // "montantAriary" field.
  double? _montantAriary;
  double get montantAriary => _montantAriary ?? 0.0;
  set montantAriary(double? val) {
    _montantAriary = val;
    debugLog();
  }

  void incrementMontantAriary(double amount) =>
      montantAriary = montantAriary + amount;

  bool hasMontantAriary() => _montantAriary != null;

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

  static PrixMenuStruct fromMap(Map<String, dynamic> data) => PrixMenuStruct(
        id: castToType<int>(data['id']),
        idPrixMenu: castToType<int>(data['idPrixMenu']),
        typePrix: data['typePrix'] as String?,
        montantAriary: castToType<double>(data['montantAriary']),
        idEtablissement: castToType<int>(data['idEtablissement']),
        links: getStructList(
          data['links'],
          LinkStruct.fromMap,
        ),
      );

  static PrixMenuStruct? maybeFromMap(dynamic data) =>
      data is Map ? PrixMenuStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'idPrixMenu': _idPrixMenu,
        'typePrix': _typePrix,
        'montantAriary': _montantAriary,
        'idEtablissement': _idEtablissement,
        'links': _links?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'idPrixMenu': serializeParam(
          _idPrixMenu,
          ParamType.int,
        ),
        'typePrix': serializeParam(
          _typePrix,
          ParamType.String,
        ),
        'montantAriary': serializeParam(
          _montantAriary,
          ParamType.double,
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

  static PrixMenuStruct fromSerializableMap(Map<String, dynamic> data) =>
      PrixMenuStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        idPrixMenu: deserializeParam(
          data['idPrixMenu'],
          ParamType.int,
          false,
        ),
        typePrix: deserializeParam(
          data['typePrix'],
          ParamType.String,
          false,
        ),
        montantAriary: deserializeParam(
          data['montantAriary'],
          ParamType.double,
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
        'idPrixMenu': debugSerializeParam(
          idPrixMenu,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
        'typePrix': debugSerializeParam(
          typePrix,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'montantAriary': debugSerializeParam(
          montantAriary,
          ParamType.double,
          name: 'double',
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
  String toString() => 'PrixMenuStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is PrixMenuStruct &&
        id == other.id &&
        idPrixMenu == other.idPrixMenu &&
        typePrix == other.typePrix &&
        montantAriary == other.montantAriary &&
        idEtablissement == other.idEtablissement &&
        listEquality.equals(links, other.links);
  }

  @override
  int get hashCode => const ListEquality()
      .hash([id, idPrixMenu, typePrix, montantAriary, idEtablissement, links]);
}

PrixMenuStruct createPrixMenuStruct({
  int? id,
  int? idPrixMenu,
  String? typePrix,
  double? montantAriary,
  int? idEtablissement,
}) =>
    PrixMenuStruct(
      id: id,
      idPrixMenu: idPrixMenu,
      typePrix: typePrix,
      montantAriary: montantAriary,
      idEtablissement: idEtablissement,
    );
