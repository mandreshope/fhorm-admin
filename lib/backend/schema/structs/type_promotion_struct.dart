// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TypePromotionStruct extends BaseStruct {
  TypePromotionStruct({
    int? idTypePromotion,
    String? nomTypePromotion,
    String? descriptionTypePromotion,
  })  : _idTypePromotion = idTypePromotion,
        _nomTypePromotion = nomTypePromotion,
        _descriptionTypePromotion = descriptionTypePromotion;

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
        idTypePromotion: castToType<int>(data['idTypePromotion']),
        nomTypePromotion: data['nomTypePromotion'] as String?,
        descriptionTypePromotion: data['descriptionTypePromotion'] as String?,
      );

  static TypePromotionStruct? maybeFromMap(dynamic data) => data is Map
      ? TypePromotionStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'idTypePromotion': _idTypePromotion,
        'nomTypePromotion': _nomTypePromotion,
        'descriptionTypePromotion': _descriptionTypePromotion,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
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
        idTypePromotion == other.idTypePromotion &&
        nomTypePromotion == other.nomTypePromotion &&
        descriptionTypePromotion == other.descriptionTypePromotion;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([idTypePromotion, nomTypePromotion, descriptionTypePromotion]);
}

TypePromotionStruct createTypePromotionStruct({
  int? idTypePromotion,
  String? nomTypePromotion,
  String? descriptionTypePromotion,
}) =>
    TypePromotionStruct(
      idTypePromotion: idTypePromotion,
      nomTypePromotion: nomTypePromotion,
      descriptionTypePromotion: descriptionTypePromotion,
    );
