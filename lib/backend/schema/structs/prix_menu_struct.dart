// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PrixMenuStruct extends BaseStruct {
  PrixMenuStruct({
    int? id,
    int? idPrixMenu,
    double? montantMin,
    double? montantMax,
    double? montantMoyen,
    List<LinkStruct>? links,
  })  : _id = id,
        _idPrixMenu = idPrixMenu,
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

  // "idPrixMenu" field.
  int? _idPrixMenu;
  int get idPrixMenu => _idPrixMenu ?? 0;
  set idPrixMenu(int? val) {
    _idPrixMenu = val;
    debugLog();
  }

  void incrementIdPrixMenu(int amount) => idPrixMenu = idPrixMenu + amount;

  bool hasIdPrixMenu() => _idPrixMenu != null;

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

  static PrixMenuStruct fromMap(Map<String, dynamic> data) => PrixMenuStruct(
        id: castToType<int>(data['id']),
        idPrixMenu: castToType<int>(data['idPrixMenu']),
        montantMin: castToType<double>(data['montantMin']),
        montantMax: castToType<double>(data['montantMax']),
        montantMoyen: castToType<double>(data['montantMoyen']),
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
        'idPrixMenu': serializeParam(
          _idPrixMenu,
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
        'idPrixMenu': debugSerializeParam(
          idPrixMenu,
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
  String toString() => 'PrixMenuStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is PrixMenuStruct &&
        id == other.id &&
        idPrixMenu == other.idPrixMenu &&
        montantMin == other.montantMin &&
        montantMax == other.montantMax &&
        montantMoyen == other.montantMoyen &&
        listEquality.equals(links, other.links);
  }

  @override
  int get hashCode => const ListEquality()
      .hash([id, idPrixMenu, montantMin, montantMax, montantMoyen, links]);
}

PrixMenuStruct createPrixMenuStruct({
  int? id,
  int? idPrixMenu,
  double? montantMin,
  double? montantMax,
  double? montantMoyen,
}) =>
    PrixMenuStruct(
      id: id,
      idPrixMenu: idPrixMenu,
      montantMin: montantMin,
      montantMax: montantMax,
      montantMoyen: montantMoyen,
    );
