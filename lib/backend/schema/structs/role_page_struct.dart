// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RolePageStruct extends BaseStruct {
  RolePageStruct({
    List<RoleStruct>? content,
    PaginationStruct? page,
  })  : _content = content != null ? LoggableList(content) : null,
        _page = page;

  // "content" field.
  LoggableList<RoleStruct>? _content;
  List<RoleStruct> get content =>
      (_content ?? LoggableList(const []))..logger = logger;
  set content(List<RoleStruct>? val) {
    if (val != null) {
      _content = LoggableList(val);
    } else {
      _content = null;
    }
    debugLog();
  }

  void updateContent(Function(List<RoleStruct>) updateFn) {
    updateFn(_content ??= LoggableList([]));
    debugLog();
  }

  bool hasContent() => _content != null;

  // "page" field.
  PaginationStruct? _page;
  PaginationStruct get page => (_page ?? PaginationStruct())..logger = logger;
  set page(PaginationStruct? val) {
    _page = val;
    debugLog();
  }

  void updatePage(Function(PaginationStruct) updateFn) {
    updateFn(_page ??= PaginationStruct());
    debugLog();
  }

  bool hasPage() => _page != null;

  static RolePageStruct fromMap(Map<String, dynamic> data) => RolePageStruct(
        content: getStructList(
          data['content'],
          RoleStruct.fromMap,
        ),
        page: data['page'] is PaginationStruct
            ? data['page']
            : PaginationStruct.maybeFromMap(data['page']),
      );

  static RolePageStruct? maybeFromMap(dynamic data) =>
      data is Map ? RolePageStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'content': _content?.map((e) => e.toMap()).toList(),
        'page': _page?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'content': serializeParam(
          _content,
          ParamType.DataStruct,
          isList: true,
        ),
        'page': serializeParam(
          _page,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static RolePageStruct fromSerializableMap(Map<String, dynamic> data) =>
      RolePageStruct(
        content: deserializeStructParam<RoleStruct>(
          data['content'],
          ParamType.DataStruct,
          true,
          structBuilder: RoleStruct.fromSerializableMap,
        ),
        page: deserializeStructParam(
          data['page'],
          ParamType.DataStruct,
          false,
          structBuilder: PaginationStruct.fromSerializableMap,
        ),
      );
  @override
  Map<String, DebugDataField> toDebugSerializableMap() => {
        'content': debugSerializeParam(
          _content,
          ParamType.DataStruct,
          isList: true,
          name: 'Role',
          nullable: false,
        ),
        'page': debugSerializeParam(
          _page,
          ParamType.DataStruct,
          name: 'Pagination',
          nullable: false,
        ),
      };

  @override
  String toString() => 'RolePageStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is RolePageStruct &&
        listEquality.equals(content, other.content) &&
        page == other.page;
  }

  @override
  int get hashCode => const ListEquality().hash([content, page]);
}

RolePageStruct createRolePageStruct({
  PaginationStruct? page,
}) =>
    RolePageStruct(
      page: page ?? PaginationStruct(),
    );
