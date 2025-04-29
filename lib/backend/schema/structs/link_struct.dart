// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LinkStruct extends BaseStruct {
  LinkStruct({
    SelfStruct? rel,
    String? href,
  })  : _rel = rel,
        _href = href;

  // "rel" field.
  SelfStruct? _rel;
  SelfStruct get rel => (_rel ?? SelfStruct())..logger = logger;
  set rel(SelfStruct? val) {
    _rel = val;
    debugLog();
  }

  void updateRel(Function(SelfStruct) updateFn) {
    updateFn(_rel ??= SelfStruct());
    debugLog();
  }

  bool hasRel() => _rel != null;

  // "href" field.
  String? _href;
  String get href => _href ?? '';
  set href(String? val) {
    _href = val;
    debugLog();
  }

  bool hasHref() => _href != null;

  static LinkStruct fromMap(Map<String, dynamic> data) => LinkStruct(
        rel: data['rel'] is SelfStruct
            ? data['rel']
            : SelfStruct.maybeFromMap(data['rel']),
        href: data['href'] as String?,
      );

  static LinkStruct? maybeFromMap(dynamic data) =>
      data is Map ? LinkStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'rel': _rel?.toMap(),
        'href': _href,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'rel': serializeParam(
          _rel,
          ParamType.DataStruct,
        ),
        'href': serializeParam(
          _href,
          ParamType.String,
        ),
      }.withoutNulls;

  static LinkStruct fromSerializableMap(Map<String, dynamic> data) =>
      LinkStruct(
        rel: deserializeStructParam(
          data['rel'],
          ParamType.DataStruct,
          false,
          structBuilder: SelfStruct.fromSerializableMap,
        ),
        href: deserializeParam(
          data['href'],
          ParamType.String,
          false,
        ),
      );
  @override
  Map<String, DebugDataField> toDebugSerializableMap() => {
        'rel': debugSerializeParam(
          _rel,
          ParamType.DataStruct,
          name: 'Self',
          nullable: false,
        ),
        'href': debugSerializeParam(
          href,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
      };

  @override
  String toString() => 'LinkStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is LinkStruct && rel == other.rel && href == other.href;
  }

  @override
  int get hashCode => const ListEquality().hash([rel, href]);
}

LinkStruct createLinkStruct({
  SelfStruct? rel,
  String? href,
}) =>
    LinkStruct(
      rel: rel ?? SelfStruct(),
      href: href,
    );
