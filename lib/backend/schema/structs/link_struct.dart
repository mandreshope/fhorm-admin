// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LinkStruct extends BaseStruct {
  LinkStruct({
    String? rel,
    String? href,
  })  : _rel = rel,
        _href = href;

  // "rel" field.
  String? _rel;
  String get rel => _rel ?? '';
  set rel(String? val) {
    _rel = val;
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
        rel: data['rel'] as String?,
        href: data['href'] as String?,
      );

  static LinkStruct? maybeFromMap(dynamic data) =>
      data is Map ? LinkStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'rel': _rel,
        'href': _href,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'rel': serializeParam(
          _rel,
          ParamType.String,
        ),
        'href': serializeParam(
          _href,
          ParamType.String,
        ),
      }.withoutNulls;

  static LinkStruct fromSerializableMap(Map<String, dynamic> data) =>
      LinkStruct(
        rel: deserializeParam(
          data['rel'],
          ParamType.String,
          false,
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
          rel,
          ParamType.String,
          name: 'String',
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
  String? rel,
  String? href,
}) =>
    LinkStruct(
      rel: rel,
      href: href,
    );
