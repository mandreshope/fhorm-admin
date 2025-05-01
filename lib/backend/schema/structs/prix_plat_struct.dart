// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PrixPlatStruct extends BaseStruct {
  PrixPlatStruct({
    int? id,
    int? idPrixPlat,
    String? typePrix,
    double? montantAriary,
    int? idEtablissement,
    List<LinkStruct>? links,
  })  : _id = id,
        _idPrixPlat = idPrixPlat,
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

  // "idPrixPlat" field.
  int? _idPrixPlat;
  int get idPrixPlat => _idPrixPlat ?? 0;
  set idPrixPlat(int? val) {
    _idPrixPlat = val;
    debugLog();
  }

  void incrementIdPrixPlat(int amount) => idPrixPlat = idPrixPlat + amount;

  bool hasIdPrixPlat() => _idPrixPlat != null;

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

  static PrixPlatStruct fromMap(Map<String, dynamic> data) => PrixPlatStruct(
        id: castToType<int>(data['id']),
        idPrixPlat: castToType<int>(data['idPrixPlat']),
        typePrix: data['typePrix'] as String?,
        montantAriary: castToType<double>(data['montantAriary']),
        idEtablissement: castToType<int>(data['idEtablissement']),
        links: getStructList(
          data['links'],
          LinkStruct.fromMap,
        ),
      );

  static PrixPlatStruct? maybeFromMap(dynamic data) =>
      data is Map ? PrixPlatStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'idPrixPlat': _idPrixPlat,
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
        'idPrixPlat': serializeParam(
          _idPrixPlat,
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

  static PrixPlatStruct fromSerializableMap(Map<String, dynamic> data) =>
      PrixPlatStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        idPrixPlat: deserializeParam(
          data['idPrixPlat'],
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
        'idPrixPlat': debugSerializeParam(
          idPrixPlat,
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
  String toString() => 'PrixPlatStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is PrixPlatStruct &&
        id == other.id &&
        idPrixPlat == other.idPrixPlat &&
        typePrix == other.typePrix &&
        montantAriary == other.montantAriary &&
        idEtablissement == other.idEtablissement &&
        listEquality.equals(links, other.links);
  }

  @override
  int get hashCode => const ListEquality()
      .hash([id, idPrixPlat, typePrix, montantAriary, idEtablissement, links]);
}

PrixPlatStruct createPrixPlatStruct({
  int? id,
  int? idPrixPlat,
  String? typePrix,
  double? montantAriary,
  int? idEtablissement,
}) =>
    PrixPlatStruct(
      id: id,
      idPrixPlat: idPrixPlat,
      typePrix: typePrix,
      montantAriary: montantAriary,
      idEtablissement: idEtablissement,
    );
