// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SelfStruct extends BaseStruct {
  SelfStruct({
    String? href,
  }) : _href = href;

  // "href" field.
  String? _href;
  String get href => _href ?? '';
  set href(String? val) {
    _href = val;
    debugLog();
  }

  bool hasHref() => _href != null;

  static SelfStruct fromMap(Map<String, dynamic> data) => SelfStruct(
        href: data['href'] as String?,
      );

  static SelfStruct? maybeFromMap(dynamic data) =>
      data is Map ? SelfStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'href': _href,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'href': serializeParam(
          _href,
          ParamType.String,
        ),
      }.withoutNulls;

  static SelfStruct fromSerializableMap(Map<String, dynamic> data) =>
      SelfStruct(
        href: deserializeParam(
          data['href'],
          ParamType.String,
          false,
        ),
      );
  @override
  Map<String, DebugDataField> toDebugSerializableMap() => {
        'href': debugSerializeParam(
          href,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
      };

  @override
  String toString() => 'SelfStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SelfStruct && href == other.href;
  }

  @override
  int get hashCode => const ListEquality().hash([href]);
}

SelfStruct createSelfStruct({
  String? href,
}) =>
    SelfStruct(
      href: href,
    );
