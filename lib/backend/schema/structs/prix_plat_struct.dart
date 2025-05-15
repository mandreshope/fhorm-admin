// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PrixPlatStruct extends BaseStruct {
  PrixPlatStruct({
    int? id,
    int? idPrixPlat,
    double? montantMin,
    double? montantMax,
    double? montantMoyen,
    List<LinkStruct>? links,
  })  : _id = id,
        _idPrixPlat = idPrixPlat,
        _montantMin = montantMin,
        _montantMax = montantMax,
        _montantMoyen = montantMoyen,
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

  // "montantMin" field.
  double? _montantMin;
  double get montantMin => _montantMin ?? 0.0;
  set montantMin(double? val) {
    _montantMin = val;
    debugLog();
  }

  void incrementMontantMin(double amount) => montantMin = montantMin + amount;

  bool hasMontantMin() => _montantMin != null;

  // "montantMax" field.
  double? _montantMax;
  double get montantMax => _montantMax ?? 0.0;
  set montantMax(double? val) {
    _montantMax = val;
    debugLog();
  }

  void incrementMontantMax(double amount) => montantMax = montantMax + amount;

  bool hasMontantMax() => _montantMax != null;

  // "montantMoyen" field.
  double? _montantMoyen;
  double get montantMoyen => _montantMoyen ?? 0.0;
  set montantMoyen(double? val) {
    _montantMoyen = val;
    debugLog();
  }

  void incrementMontantMoyen(double amount) =>
      montantMoyen = montantMoyen + amount;

  bool hasMontantMoyen() => _montantMoyen != null;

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
        montantMin: castToType<double>(data['montantMin']),
        montantMax: castToType<double>(data['montantMax']),
        montantMoyen: castToType<double>(data['montantMoyen']),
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
        'montantMin': _montantMin,
        'montantMax': _montantMax,
        'montantMoyen': _montantMoyen,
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
        'montantMin': serializeParam(
          _montantMin,
          ParamType.double,
        ),
        'montantMax': serializeParam(
          _montantMax,
          ParamType.double,
        ),
        'montantMoyen': serializeParam(
          _montantMoyen,
          ParamType.double,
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
        montantMin: deserializeParam(
          data['montantMin'],
          ParamType.double,
          false,
        ),
        montantMax: deserializeParam(
          data['montantMax'],
          ParamType.double,
          false,
        ),
        montantMoyen: deserializeParam(
          data['montantMoyen'],
          ParamType.double,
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
        'montantMin': debugSerializeParam(
          montantMin,
          ParamType.double,
          name: 'double',
          nullable: false,
        ),
        'montantMax': debugSerializeParam(
          montantMax,
          ParamType.double,
          name: 'double',
          nullable: false,
        ),
        'montantMoyen': debugSerializeParam(
          montantMoyen,
          ParamType.double,
          name: 'double',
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
        montantMin == other.montantMin &&
        montantMax == other.montantMax &&
        montantMoyen == other.montantMoyen &&
        listEquality.equals(links, other.links);
  }

  @override
  int get hashCode => const ListEquality()
      .hash([id, idPrixPlat, montantMin, montantMax, montantMoyen, links]);
}

PrixPlatStruct createPrixPlatStruct({
  int? id,
  int? idPrixPlat,
  double? montantMin,
  double? montantMax,
  double? montantMoyen,
}) =>
    PrixPlatStruct(
      id: id,
      idPrixPlat: idPrixPlat,
      montantMin: montantMin,
      montantMax: montantMax,
      montantMoyen: montantMoyen,
    );
