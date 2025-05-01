// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TypePromotionStruct extends BaseStruct {
  TypePromotionStruct({
    int? id,
    int? idTypePromotion,
    String? nomTypePromotion,
    String? descriptionTypePromotion,
  })  : _id = id,
        _idTypePromotion = idTypePromotion,
        _nomTypePromotion = nomTypePromotion,
        _descriptionTypePromotion = descriptionTypePromotion;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) {
    _id = val;
    debugLog();
  }

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "idTypePromotion" field.
  int? _idTypePromotion;
  int get idTypePromotion => _idTypePromotion ?? 0;
  set idTypePromotion(int? val) {
    _idTypePromotion = val;
    debugLog();
  }

  void incrementIdTypePromotion(int amount) =>
      idTypePromotion = idTypePromotion + amount;

  bool hasIdTypePromotion() => _idTypePromotion != null;

  // "nomTypePromotion" field.
  String? _nomTypePromotion;
  String get nomTypePromotion => _nomTypePromotion ?? '';
  set nomTypePromotion(String? val) {
    _nomTypePromotion = val;
    debugLog();
  }

  bool hasNomTypePromotion() => _nomTypePromotion != null;

  // "descriptionTypePromotion" field.
  String? _descriptionTypePromotion;
  String get descriptionTypePromotion => _descriptionTypePromotion ?? '';
  set descriptionTypePromotion(String? val) {
    _descriptionTypePromotion = val;
    debugLog();
  }

  bool hasDescriptionTypePromotion() => _descriptionTypePromotion != null;

  static TypePromotionStruct fromMap(Map<String, dynamic> data) =>
      TypePromotionStruct(
        id: castToType<int>(data['id']),
        idTypePromotion: castToType<int>(data['idTypePromotion']),
        nomTypePromotion: data['nomTypePromotion'] as String?,
        descriptionTypePromotion: data['descriptionTypePromotion'] as String?,
      );

  static TypePromotionStruct? maybeFromMap(dynamic data) => data is Map
      ? TypePromotionStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'idTypePromotion': _idTypePromotion,
        'nomTypePromotion': _nomTypePromotion,
        'descriptionTypePromotion': _descriptionTypePromotion,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'idTypePromotion': serializeParam(
          _idTypePromotion,
          ParamType.int,
        ),
        'nomTypePromotion': serializeParam(
          _nomTypePromotion,
          ParamType.String,
        ),
        'descriptionTypePromotion': serializeParam(
          _descriptionTypePromotion,
          ParamType.String,
        ),
      }.withoutNulls;

  static TypePromotionStruct fromSerializableMap(Map<String, dynamic> data) =>
      TypePromotionStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        idTypePromotion: deserializeParam(
          data['idTypePromotion'],
          ParamType.int,
          false,
        ),
        nomTypePromotion: deserializeParam(
          data['nomTypePromotion'],
          ParamType.String,
          false,
        ),
        descriptionTypePromotion: deserializeParam(
          data['descriptionTypePromotion'],
          ParamType.String,
          false,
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
        'idTypePromotion': debugSerializeParam(
          idTypePromotion,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
        'nomTypePromotion': debugSerializeParam(
          nomTypePromotion,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'descriptionTypePromotion': debugSerializeParam(
          descriptionTypePromotion,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
      };

  @override
  String toString() => 'TypePromotionStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TypePromotionStruct &&
        id == other.id &&
        idTypePromotion == other.idTypePromotion &&
        nomTypePromotion == other.nomTypePromotion &&
        descriptionTypePromotion == other.descriptionTypePromotion;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([id, idTypePromotion, nomTypePromotion, descriptionTypePromotion]);
}

TypePromotionStruct createTypePromotionStruct({
  int? id,
  int? idTypePromotion,
  String? nomTypePromotion,
  String? descriptionTypePromotion,
}) =>
    TypePromotionStruct(
      id: id,
      idTypePromotion: idTypePromotion,
      nomTypePromotion: nomTypePromotion,
      descriptionTypePromotion: descriptionTypePromotion,
    );
