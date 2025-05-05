// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PromotionStruct extends BaseStruct {
  PromotionStruct({
    int? id,
    int? idPromotion,
    String? nomPromotion,
    String? descriptionPromotion,
    String? dateDebutPromotion,
    String? dateFinPromotion,
    String? imagePromotion,
    String? imagesGaleriePromotion,
    int? pourcentageReduction,
    int? idTypePromotion,
    TypePromotionStruct? typePromotion,
    int? idEtablissement,
    List<LinkStruct>? links,
  })  : _id = id,
        _idPromotion = idPromotion,
        _nomPromotion = nomPromotion,
        _descriptionPromotion = descriptionPromotion,
        _dateDebutPromotion = dateDebutPromotion,
        _dateFinPromotion = dateFinPromotion,
        _imagePromotion = imagePromotion,
        _imagesGaleriePromotion = imagesGaleriePromotion,
        _pourcentageReduction = pourcentageReduction,
        _idTypePromotion = idTypePromotion,
        _typePromotion = typePromotion,
        _idEtablissement = idEtablissement,
        _links = links != null ? LoggableList(links) : null;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) {
    _id = val;
    debugLog();
  }

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "idPromotion" field.
  int? _idPromotion;
  int get idPromotion => _idPromotion ?? 0;
  set idPromotion(int? val) {
    _idPromotion = val;
    debugLog();
  }

  void incrementIdPromotion(int amount) => idPromotion = idPromotion + amount;

  bool hasIdPromotion() => _idPromotion != null;

  // "nomPromotion" field.
  String? _nomPromotion;
  String get nomPromotion => _nomPromotion ?? '';
  set nomPromotion(String? val) {
    _nomPromotion = val;
    debugLog();
  }

  bool hasNomPromotion() => _nomPromotion != null;

  // "descriptionPromotion" field.
  String? _descriptionPromotion;
  String get descriptionPromotion => _descriptionPromotion ?? '';
  set descriptionPromotion(String? val) {
    _descriptionPromotion = val;
    debugLog();
  }

  bool hasDescriptionPromotion() => _descriptionPromotion != null;

  // "dateDebutPromotion" field.
  String? _dateDebutPromotion;
  String get dateDebutPromotion => _dateDebutPromotion ?? '';
  set dateDebutPromotion(String? val) {
    _dateDebutPromotion = val;
    debugLog();
  }

  bool hasDateDebutPromotion() => _dateDebutPromotion != null;

  // "dateFinPromotion" field.
  String? _dateFinPromotion;
  String get dateFinPromotion => _dateFinPromotion ?? '';
  set dateFinPromotion(String? val) {
    _dateFinPromotion = val;
    debugLog();
  }

  bool hasDateFinPromotion() => _dateFinPromotion != null;

  // "imagePromotion" field.
  String? _imagePromotion;
  String get imagePromotion => _imagePromotion ?? '';
  set imagePromotion(String? val) {
    _imagePromotion = val;
    debugLog();
  }

  bool hasImagePromotion() => _imagePromotion != null;

  // "imagesGaleriePromotion" field.
  String? _imagesGaleriePromotion;
  String get imagesGaleriePromotion => _imagesGaleriePromotion ?? '';
  set imagesGaleriePromotion(String? val) {
    _imagesGaleriePromotion = val;
    debugLog();
  }

  bool hasImagesGaleriePromotion() => _imagesGaleriePromotion != null;

  // "pourcentageReduction" field.
  int? _pourcentageReduction;
  int get pourcentageReduction => _pourcentageReduction ?? 0;
  set pourcentageReduction(int? val) {
    _pourcentageReduction = val;
    debugLog();
  }

  void incrementPourcentageReduction(int amount) =>
      pourcentageReduction = pourcentageReduction + amount;

  bool hasPourcentageReduction() => _pourcentageReduction != null;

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

  // "typePromotion" field.
  TypePromotionStruct? _typePromotion;
  TypePromotionStruct get typePromotion =>
      (_typePromotion ?? TypePromotionStruct())..logger = logger;
  set typePromotion(TypePromotionStruct? val) {
    _typePromotion = val;
    debugLog();
  }

  void updateTypePromotion(Function(TypePromotionStruct) updateFn) {
    updateFn(_typePromotion ??= TypePromotionStruct());
    debugLog();
  }

  bool hasTypePromotion() => _typePromotion != null;

  // "idEtablissement" field.
  int? _idEtablissement;
  int get idEtablissement => _idEtablissement ?? 0;
  set idEtablissement(int? val) {
    _idEtablissement = val;
    debugLog();
  }

  void incrementIdEtablissement(int amount) =>
      idEtablissement = idEtablissement + amount;

  bool hasIdEtablissement() => _idEtablissement != null;

  // "links" field.
  LoggableList<LinkStruct>? _links;
  List<LinkStruct> get links =>
      (_links ?? LoggableList(const []))..logger = logger;
  set links(List<LinkStruct>? val) {
    if (val != null) {
      _links = LoggableList(val);
    } else {
      _links = null;
    }
    debugLog();
  }

  void updateLinks(Function(List<LinkStruct>) updateFn) {
    updateFn(_links ??= LoggableList([]));
    debugLog();
  }

  bool hasLinks() => _links != null;

  static PromotionStruct fromMap(Map<String, dynamic> data) => PromotionStruct(
        id: castToType<int>(data['id']),
        idPromotion: castToType<int>(data['idPromotion']),
        nomPromotion: data['nomPromotion'] as String?,
        descriptionPromotion: data['descriptionPromotion'] as String?,
        dateDebutPromotion: data['dateDebutPromotion'] as String?,
        dateFinPromotion: data['dateFinPromotion'] as String?,
        imagePromotion: data['imagePromotion'] as String?,
        imagesGaleriePromotion: data['imagesGaleriePromotion'] as String?,
        pourcentageReduction: castToType<int>(data['pourcentageReduction']),
        idTypePromotion: castToType<int>(data['idTypePromotion']),
        typePromotion: data['typePromotion'] is TypePromotionStruct
            ? data['typePromotion']
            : TypePromotionStruct.maybeFromMap(data['typePromotion']),
        idEtablissement: castToType<int>(data['idEtablissement']),
        links: getStructList(
          data['links'],
          LinkStruct.fromMap,
        ),
      );

  static PromotionStruct? maybeFromMap(dynamic data) => data is Map
      ? PromotionStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'idPromotion': _idPromotion,
        'nomPromotion': _nomPromotion,
        'descriptionPromotion': _descriptionPromotion,
        'dateDebutPromotion': _dateDebutPromotion,
        'dateFinPromotion': _dateFinPromotion,
        'imagePromotion': _imagePromotion,
        'imagesGaleriePromotion': _imagesGaleriePromotion,
        'pourcentageReduction': _pourcentageReduction,
        'idTypePromotion': _idTypePromotion,
        'typePromotion': _typePromotion?.toMap(),
        'idEtablissement': _idEtablissement,
        'links': _links?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'idPromotion': serializeParam(
          _idPromotion,
          ParamType.int,
        ),
        'nomPromotion': serializeParam(
          _nomPromotion,
          ParamType.String,
        ),
        'descriptionPromotion': serializeParam(
          _descriptionPromotion,
          ParamType.String,
        ),
        'dateDebutPromotion': serializeParam(
          _dateDebutPromotion,
          ParamType.String,
        ),
        'dateFinPromotion': serializeParam(
          _dateFinPromotion,
          ParamType.String,
        ),
        'imagePromotion': serializeParam(
          _imagePromotion,
          ParamType.String,
        ),
        'imagesGaleriePromotion': serializeParam(
          _imagesGaleriePromotion,
          ParamType.String,
        ),
        'pourcentageReduction': serializeParam(
          _pourcentageReduction,
          ParamType.int,
        ),
        'idTypePromotion': serializeParam(
          _idTypePromotion,
          ParamType.int,
        ),
        'typePromotion': serializeParam(
          _typePromotion,
          ParamType.DataStruct,
        ),
        'idEtablissement': serializeParam(
          _idEtablissement,
          ParamType.int,
        ),
        'links': serializeParam(
          _links,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static PromotionStruct fromSerializableMap(Map<String, dynamic> data) =>
      PromotionStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        idPromotion: deserializeParam(
          data['idPromotion'],
          ParamType.int,
          false,
        ),
        nomPromotion: deserializeParam(
          data['nomPromotion'],
          ParamType.String,
          false,
        ),
        descriptionPromotion: deserializeParam(
          data['descriptionPromotion'],
          ParamType.String,
          false,
        ),
        dateDebutPromotion: deserializeParam(
          data['dateDebutPromotion'],
          ParamType.String,
          false,
        ),
        dateFinPromotion: deserializeParam(
          data['dateFinPromotion'],
          ParamType.String,
          false,
        ),
        imagePromotion: deserializeParam(
          data['imagePromotion'],
          ParamType.String,
          false,
        ),
        imagesGaleriePromotion: deserializeParam(
          data['imagesGaleriePromotion'],
          ParamType.String,
          false,
        ),
        pourcentageReduction: deserializeParam(
          data['pourcentageReduction'],
          ParamType.int,
          false,
        ),
        idTypePromotion: deserializeParam(
          data['idTypePromotion'],
          ParamType.int,
          false,
        ),
        typePromotion: deserializeStructParam(
          data['typePromotion'],
          ParamType.DataStruct,
          false,
          structBuilder: TypePromotionStruct.fromSerializableMap,
        ),
        idEtablissement: deserializeParam(
          data['idEtablissement'],
          ParamType.int,
          false,
        ),
        links: deserializeStructParam<LinkStruct>(
          data['links'],
          ParamType.DataStruct,
          true,
          structBuilder: LinkStruct.fromSerializableMap,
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
        'idPromotion': debugSerializeParam(
          idPromotion,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
        'nomPromotion': debugSerializeParam(
          nomPromotion,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'descriptionPromotion': debugSerializeParam(
          descriptionPromotion,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'dateDebutPromotion': debugSerializeParam(
          dateDebutPromotion,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'dateFinPromotion': debugSerializeParam(
          dateFinPromotion,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'imagePromotion': debugSerializeParam(
          imagePromotion,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'imagesGaleriePromotion': debugSerializeParam(
          imagesGaleriePromotion,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'pourcentageReduction': debugSerializeParam(
          pourcentageReduction,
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
        'typePromotion': debugSerializeParam(
          _typePromotion,
          ParamType.DataStruct,
          name: 'TypePromotion',
          nullable: false,
        ),
        'idEtablissement': debugSerializeParam(
          idEtablissement,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
        'links': debugSerializeParam(
          _links,
          ParamType.DataStruct,
          isList: true,
          name: 'Link',
          nullable: false,
        ),
      };

  @override
  String toString() => 'PromotionStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is PromotionStruct &&
        id == other.id &&
        idPromotion == other.idPromotion &&
        nomPromotion == other.nomPromotion &&
        descriptionPromotion == other.descriptionPromotion &&
        dateDebutPromotion == other.dateDebutPromotion &&
        dateFinPromotion == other.dateFinPromotion &&
        imagePromotion == other.imagePromotion &&
        imagesGaleriePromotion == other.imagesGaleriePromotion &&
        pourcentageReduction == other.pourcentageReduction &&
        idTypePromotion == other.idTypePromotion &&
        typePromotion == other.typePromotion &&
        idEtablissement == other.idEtablissement &&
        listEquality.equals(links, other.links);
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        idPromotion,
        nomPromotion,
        descriptionPromotion,
        dateDebutPromotion,
        dateFinPromotion,
        imagePromotion,
        imagesGaleriePromotion,
        pourcentageReduction,
        idTypePromotion,
        typePromotion,
        idEtablissement,
        links
      ]);
}

PromotionStruct createPromotionStruct({
  int? id,
  int? idPromotion,
  String? nomPromotion,
  String? descriptionPromotion,
  String? dateDebutPromotion,
  String? dateFinPromotion,
  String? imagePromotion,
  String? imagesGaleriePromotion,
  int? pourcentageReduction,
  int? idTypePromotion,
  TypePromotionStruct? typePromotion,
  int? idEtablissement,
}) =>
    PromotionStruct(
      id: id,
      idPromotion: idPromotion,
      nomPromotion: nomPromotion,
      descriptionPromotion: descriptionPromotion,
      dateDebutPromotion: dateDebutPromotion,
      dateFinPromotion: dateFinPromotion,
      imagePromotion: imagePromotion,
      imagesGaleriePromotion: imagesGaleriePromotion,
      pourcentageReduction: pourcentageReduction,
      idTypePromotion: idTypePromotion,
      typePromotion: typePromotion ?? TypePromotionStruct(),
      idEtablissement: idEtablissement,
    );
