// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CategorieEtablissementPageStruct extends BaseStruct {
  CategorieEtablissementPageStruct({
    List<CategorieEtablissementStruct>? content,
    PaginationStruct? page,
  })  : _content = content != null ? LoggableList(content) : null,
        _page = page;

  // "content" field.
  LoggableList<CategorieEtablissementStruct>? _content;
  List<CategorieEtablissementStruct> get content =>
      (_content ?? LoggableList(const []))..logger = logger;
  set content(List<CategorieEtablissementStruct>? val) {
    if (val != null) {
      _content = LoggableList(val);
    } else {
      _content = null;
    }
    debugLog();
  }

  void updateContent(Function(List<CategorieEtablissementStruct>) updateFn) {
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

  static CategorieEtablissementPageStruct fromMap(Map<String, dynamic> data) =>
      CategorieEtablissementPageStruct(
        content: getStructList(
          data['content'],
          CategorieEtablissementStruct.fromMap,
        ),
        page: data['page'] is PaginationStruct
            ? data['page']
            : PaginationStruct.maybeFromMap(data['page']),
      );

  static CategorieEtablissementPageStruct? maybeFromMap(dynamic data) => data
          is Map
      ? CategorieEtablissementPageStruct.fromMap(data.cast<String, dynamic>())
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

  static CategorieEtablissementPageStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      CategorieEtablissementPageStruct(
        content: deserializeStructParam<CategorieEtablissementStruct>(
          data['content'],
          ParamType.DataStruct,
          true,
          structBuilder: CategorieEtablissementStruct.fromSerializableMap,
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
          name: 'CategorieEtablissement',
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
  String toString() => 'CategorieEtablissementPageStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is CategorieEtablissementPageStruct &&
        listEquality.equals(content, other.content) &&
        page == other.page;
  }

  @override
  int get hashCode => const ListEquality().hash([content, page]);
}

CategorieEtablissementPageStruct createCategorieEtablissementPageStruct({
  PaginationStruct? page,
}) =>
    CategorieEtablissementPageStruct(
      page: page ?? PaginationStruct(),
    );
