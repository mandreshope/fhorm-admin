// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TypeChambrePageStruct extends BaseStruct {
  TypeChambrePageStruct({
    List<TypeChambreStruct>? content,
    PaginationStruct? page,
  })  : _content = content != null ? LoggableList(content) : null,
        _page = page;

  // "content" field.
  LoggableList<TypeChambreStruct>? _content;
  List<TypeChambreStruct> get content =>
      (_content ?? LoggableList(const []))..logger = logger;
  set content(List<TypeChambreStruct>? val) {
    if (val != null) {
      _content = LoggableList(val);
    } else {
      _content = null;
    }
    debugLog();
  }

  void updateContent(Function(List<TypeChambreStruct>) updateFn) {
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

  static TypeChambrePageStruct fromMap(Map<String, dynamic> data) =>
      TypeChambrePageStruct(
        content: getStructList(
          data['content'],
          TypeChambreStruct.fromMap,
        ),
        page: data['page'] is PaginationStruct
            ? data['page']
            : PaginationStruct.maybeFromMap(data['page']),
      );

  static TypeChambrePageStruct? maybeFromMap(dynamic data) => data is Map
      ? TypeChambrePageStruct.fromMap(data.cast<String, dynamic>())
      : null;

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

  static TypeChambrePageStruct fromSerializableMap(Map<String, dynamic> data) =>
      TypeChambrePageStruct(
        content: deserializeStructParam<TypeChambreStruct>(
          data['content'],
          ParamType.DataStruct,
          true,
          structBuilder: TypeChambreStruct.fromSerializableMap,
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
          name: 'TypeChambre',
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
  String toString() => 'TypeChambrePageStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is TypeChambrePageStruct &&
        listEquality.equals(content, other.content) &&
        page == other.page;
  }

  @override
  int get hashCode => const ListEquality().hash([content, page]);
}

TypeChambrePageStruct createTypeChambrePageStruct({
  PaginationStruct? page,
}) =>
    TypeChambrePageStruct(
      page: page ?? PaginationStruct(),
    );
