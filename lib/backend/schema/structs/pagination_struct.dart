// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PaginationStruct extends BaseStruct {
  PaginationStruct({
    int? size,
    int? totalElements,
    int? totalPages,
    int? number,
  })  : _size = size,
        _totalElements = totalElements,
        _totalPages = totalPages,
        _number = number;

  // "size" field.
  int? _size;
  int get size => _size ?? 0;
  set size(int? val) {
    _size = val;
    debugLog();
  }

  void incrementSize(int amount) => size = size + amount;

  bool hasSize() => _size != null;

  // "totalElements" field.
  int? _totalElements;
  int get totalElements => _totalElements ?? 0;
  set totalElements(int? val) {
    _totalElements = val;
    debugLog();
  }

  void incrementTotalElements(int amount) =>
      totalElements = totalElements + amount;

  bool hasTotalElements() => _totalElements != null;

  // "totalPages" field.
  int? _totalPages;
  int get totalPages => _totalPages ?? 0;
  set totalPages(int? val) {
    _totalPages = val;
    debugLog();
  }

  void incrementTotalPages(int amount) => totalPages = totalPages + amount;

  bool hasTotalPages() => _totalPages != null;

  // "number" field.
  int? _number;
  int get number => _number ?? 0;
  set number(int? val) {
    _number = val;
    debugLog();
  }

  void incrementNumber(int amount) => number = number + amount;

  bool hasNumber() => _number != null;

  static PaginationStruct fromMap(Map<String, dynamic> data) =>
      PaginationStruct(
        size: castToType<int>(data['size']),
        totalElements: castToType<int>(data['totalElements']),
        totalPages: castToType<int>(data['totalPages']),
        number: castToType<int>(data['number']),
      );

  static PaginationStruct? maybeFromMap(dynamic data) => data is Map
      ? PaginationStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'size': _size,
        'totalElements': _totalElements,
        'totalPages': _totalPages,
        'number': _number,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'size': serializeParam(
          _size,
          ParamType.int,
        ),
        'totalElements': serializeParam(
          _totalElements,
          ParamType.int,
        ),
        'totalPages': serializeParam(
          _totalPages,
          ParamType.int,
        ),
        'number': serializeParam(
          _number,
          ParamType.int,
        ),
      }.withoutNulls;

  static PaginationStruct fromSerializableMap(Map<String, dynamic> data) =>
      PaginationStruct(
        size: deserializeParam(
          data['size'],
          ParamType.int,
          false,
        ),
        totalElements: deserializeParam(
          data['totalElements'],
          ParamType.int,
          false,
        ),
        totalPages: deserializeParam(
          data['totalPages'],
          ParamType.int,
          false,
        ),
        number: deserializeParam(
          data['number'],
          ParamType.int,
          false,
        ),
      );
  @override
  Map<String, DebugDataField> toDebugSerializableMap() => {
        'size': debugSerializeParam(
          size,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
        'totalElements': debugSerializeParam(
          totalElements,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
        'totalPages': debugSerializeParam(
          totalPages,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
        'number': debugSerializeParam(
          number,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
      };

  @override
  String toString() => 'PaginationStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PaginationStruct &&
        size == other.size &&
        totalElements == other.totalElements &&
        totalPages == other.totalPages &&
        number == other.number;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([size, totalElements, totalPages, number]);
}

PaginationStruct createPaginationStruct({
  int? size,
  int? totalElements,
  int? totalPages,
  int? number,
}) =>
    PaginationStruct(
      size: size,
      totalElements: totalElements,
      totalPages: totalPages,
      number: number,
    );
