// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LinkStruct extends BaseStruct {
  LinkStruct({
    SelfStruct? self,
  }) : _self = self;

  // "self" field.
  SelfStruct? _self;
  SelfStruct get self => (_self ?? SelfStruct())..logger = logger;
  set self(SelfStruct? val) {
    _self = val;
    debugLog();
  }

  void updateSelf(Function(SelfStruct) updateFn) {
    updateFn(_self ??= SelfStruct());
    debugLog();
  }

  bool hasSelf() => _self != null;

  static LinkStruct fromMap(Map<String, dynamic> data) => LinkStruct(
        self: data['self'] is SelfStruct
            ? data['self']
            : SelfStruct.maybeFromMap(data['self']),
      );

  static LinkStruct? maybeFromMap(dynamic data) =>
      data is Map ? LinkStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'self': _self?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'self': serializeParam(
          _self,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static LinkStruct fromSerializableMap(Map<String, dynamic> data) =>
      LinkStruct(
        self: deserializeStructParam(
          data['self'],
          ParamType.DataStruct,
          false,
          structBuilder: SelfStruct.fromSerializableMap,
        ),
      );
  @override
  Map<String, DebugDataField> toDebugSerializableMap() => {
        'self': debugSerializeParam(
          _self,
          ParamType.DataStruct,
          name: 'Self',
          nullable: false,
        ),
      };

  @override
  String toString() => 'LinkStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is LinkStruct && self == other.self;
  }

  @override
  int get hashCode => const ListEquality().hash([self]);
}

LinkStruct createLinkStruct({
  SelfStruct? self,
}) =>
    LinkStruct(
      self: self ?? SelfStruct(),
    );
