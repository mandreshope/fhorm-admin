// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EtablissementStruct extends BaseStruct {
  EtablissementStruct({
    int? idEtablissement,
    String? nomEtablissement,
    String? adresseEtablissement,
    String? telephoneEtablissement,
    String? emailEtablissement,
    String? siteWebEtablissement,
    String? imageProfilEtablissement,
    String? imagesGalerieEtablissement,
    String? descriptionEtablissement,
    String? ouvertureEtablissement,
    double? latitudeEtablissement,
    double? longitudeEtablissement,
    bool? parkingPrivee,
    int? nombreChambre,
    int? nombreEtoile,
    CategorieEtablissementStruct? categorieEtablissement,
    RegionStruct? region,
    List<TypesCuisineStruct>? typesCuisine,
    List<TypeChambreStruct>? typeChambre,
    List<PrixMenusStruct>? prixMenus,
    List<PrixPlatStruct>? prixPlats,
    List<PromotionsStruct>? promotions,
  })  : _idEtablissement = idEtablissement,
        _nomEtablissement = nomEtablissement,
        _adresseEtablissement = adresseEtablissement,
        _telephoneEtablissement = telephoneEtablissement,
        _emailEtablissement = emailEtablissement,
        _siteWebEtablissement = siteWebEtablissement,
        _imageProfilEtablissement = imageProfilEtablissement,
        _imagesGalerieEtablissement = imagesGalerieEtablissement,
        _descriptionEtablissement = descriptionEtablissement,
        _ouvertureEtablissement = ouvertureEtablissement,
        _latitudeEtablissement = latitudeEtablissement,
        _longitudeEtablissement = longitudeEtablissement,
        _parkingPrivee = parkingPrivee,
        _nombreChambre = nombreChambre,
        _nombreEtoile = nombreEtoile,
        _categorieEtablissement = categorieEtablissement,
        _region = region,
        _typesCuisine =
            typesCuisine != null ? LoggableList(typesCuisine) : null,
        _typeChambre = typeChambre != null ? LoggableList(typeChambre) : null,
        _prixMenus = prixMenus != null ? LoggableList(prixMenus) : null,
        _prixPlats = prixPlats != null ? LoggableList(prixPlats) : null,
        _promotions = promotions != null ? LoggableList(promotions) : null;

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

  // "nomEtablissement" field.
  String? _nomEtablissement;
  String get nomEtablissement => _nomEtablissement ?? '';
  set nomEtablissement(String? val) {
    _nomEtablissement = val;
    debugLog();
  }

  bool hasNomEtablissement() => _nomEtablissement != null;

  // "adresseEtablissement" field.
  String? _adresseEtablissement;
  String get adresseEtablissement => _adresseEtablissement ?? '';
  set adresseEtablissement(String? val) {
    _adresseEtablissement = val;
    debugLog();
  }

  bool hasAdresseEtablissement() => _adresseEtablissement != null;

  // "telephoneEtablissement" field.
  String? _telephoneEtablissement;
  String get telephoneEtablissement => _telephoneEtablissement ?? '';
  set telephoneEtablissement(String? val) {
    _telephoneEtablissement = val;
    debugLog();
  }

  bool hasTelephoneEtablissement() => _telephoneEtablissement != null;

  // "emailEtablissement" field.
  String? _emailEtablissement;
  String get emailEtablissement => _emailEtablissement ?? '';
  set emailEtablissement(String? val) {
    _emailEtablissement = val;
    debugLog();
  }

  bool hasEmailEtablissement() => _emailEtablissement != null;

  // "siteWebEtablissement" field.
  String? _siteWebEtablissement;
  String get siteWebEtablissement => _siteWebEtablissement ?? '';
  set siteWebEtablissement(String? val) {
    _siteWebEtablissement = val;
    debugLog();
  }

  bool hasSiteWebEtablissement() => _siteWebEtablissement != null;

  // "imageProfilEtablissement" field.
  String? _imageProfilEtablissement;
  String get imageProfilEtablissement => _imageProfilEtablissement ?? '';
  set imageProfilEtablissement(String? val) {
    _imageProfilEtablissement = val;
    debugLog();
  }

  bool hasImageProfilEtablissement() => _imageProfilEtablissement != null;

  // "imagesGalerieEtablissement" field.
  String? _imagesGalerieEtablissement;
  String get imagesGalerieEtablissement => _imagesGalerieEtablissement ?? '';
  set imagesGalerieEtablissement(String? val) {
    _imagesGalerieEtablissement = val;
    debugLog();
  }

  bool hasImagesGalerieEtablissement() => _imagesGalerieEtablissement != null;

  // "descriptionEtablissement" field.
  String? _descriptionEtablissement;
  String get descriptionEtablissement => _descriptionEtablissement ?? '';
  set descriptionEtablissement(String? val) {
    _descriptionEtablissement = val;
    debugLog();
  }

  bool hasDescriptionEtablissement() => _descriptionEtablissement != null;

  // "ouvertureEtablissement" field.
  String? _ouvertureEtablissement;
  String get ouvertureEtablissement => _ouvertureEtablissement ?? '';
  set ouvertureEtablissement(String? val) {
    _ouvertureEtablissement = val;
    debugLog();
  }

  bool hasOuvertureEtablissement() => _ouvertureEtablissement != null;

  // "latitudeEtablissement" field.
  double? _latitudeEtablissement;
  double get latitudeEtablissement => _latitudeEtablissement ?? 0.0;
  set latitudeEtablissement(double? val) {
    _latitudeEtablissement = val;
    debugLog();
  }

  void incrementLatitudeEtablissement(double amount) =>
      latitudeEtablissement = latitudeEtablissement + amount;

  bool hasLatitudeEtablissement() => _latitudeEtablissement != null;

  // "longitudeEtablissement" field.
  double? _longitudeEtablissement;
  double get longitudeEtablissement => _longitudeEtablissement ?? 0.0;
  set longitudeEtablissement(double? val) {
    _longitudeEtablissement = val;
    debugLog();
  }

  void incrementLongitudeEtablissement(double amount) =>
      longitudeEtablissement = longitudeEtablissement + amount;

  bool hasLongitudeEtablissement() => _longitudeEtablissement != null;

  // "parkingPrivee" field.
  bool? _parkingPrivee;
  bool get parkingPrivee => _parkingPrivee ?? false;
  set parkingPrivee(bool? val) {
    _parkingPrivee = val;
    debugLog();
  }

  bool hasParkingPrivee() => _parkingPrivee != null;

  // "nombreChambre" field.
  int? _nombreChambre;
  int get nombreChambre => _nombreChambre ?? 0;
  set nombreChambre(int? val) {
    _nombreChambre = val;
    debugLog();
  }

  void incrementNombreChambre(int amount) =>
      nombreChambre = nombreChambre + amount;

  bool hasNombreChambre() => _nombreChambre != null;

  // "nombreEtoile" field.
  int? _nombreEtoile;
  int get nombreEtoile => _nombreEtoile ?? 0;
  set nombreEtoile(int? val) {
    _nombreEtoile = val;
    debugLog();
  }

  void incrementNombreEtoile(int amount) =>
      nombreEtoile = nombreEtoile + amount;

  bool hasNombreEtoile() => _nombreEtoile != null;

  // "categorieEtablissement" field.
  CategorieEtablissementStruct? _categorieEtablissement;
  CategorieEtablissementStruct get categorieEtablissement =>
      (_categorieEtablissement ?? CategorieEtablissementStruct())
        ..logger = logger;
  set categorieEtablissement(CategorieEtablissementStruct? val) {
    _categorieEtablissement = val;
    debugLog();
  }

  void updateCategorieEtablissement(
      Function(CategorieEtablissementStruct) updateFn) {
    updateFn(_categorieEtablissement ??= CategorieEtablissementStruct());
    debugLog();
  }

  bool hasCategorieEtablissement() => _categorieEtablissement != null;

  // "region" field.
  RegionStruct? _region;
  RegionStruct get region => (_region ?? RegionStruct())..logger = logger;
  set region(RegionStruct? val) {
    _region = val;
    debugLog();
  }

  void updateRegion(Function(RegionStruct) updateFn) {
    updateFn(_region ??= RegionStruct());
    debugLog();
  }

  bool hasRegion() => _region != null;

  // "typesCuisine" field.
  LoggableList<TypesCuisineStruct>? _typesCuisine;
  List<TypesCuisineStruct> get typesCuisine =>
      (_typesCuisine ?? LoggableList(const []))..logger = logger;
  set typesCuisine(List<TypesCuisineStruct>? val) {
    if (val != null) {
      _typesCuisine = LoggableList(val);
    } else {
      _typesCuisine = null;
    }
    debugLog();
  }

  void updateTypesCuisine(Function(List<TypesCuisineStruct>) updateFn) {
    updateFn(_typesCuisine ??= LoggableList([]));
    debugLog();
  }

  bool hasTypesCuisine() => _typesCuisine != null;

  // "typeChambre" field.
  LoggableList<TypeChambreStruct>? _typeChambre;
  List<TypeChambreStruct> get typeChambre =>
      (_typeChambre ?? LoggableList(const []))..logger = logger;
  set typeChambre(List<TypeChambreStruct>? val) {
    if (val != null) {
      _typeChambre = LoggableList(val);
    } else {
      _typeChambre = null;
    }
    debugLog();
  }

  void updateTypeChambre(Function(List<TypeChambreStruct>) updateFn) {
    updateFn(_typeChambre ??= LoggableList([]));
    debugLog();
  }

  bool hasTypeChambre() => _typeChambre != null;

  // "prixMenus" field.
  LoggableList<PrixMenusStruct>? _prixMenus;
  List<PrixMenusStruct> get prixMenus =>
      (_prixMenus ?? LoggableList(const []))..logger = logger;
  set prixMenus(List<PrixMenusStruct>? val) {
    if (val != null) {
      _prixMenus = LoggableList(val);
    } else {
      _prixMenus = null;
    }
    debugLog();
  }

  void updatePrixMenus(Function(List<PrixMenusStruct>) updateFn) {
    updateFn(_prixMenus ??= LoggableList([]));
    debugLog();
  }

  bool hasPrixMenus() => _prixMenus != null;

  // "prixPlats" field.
  LoggableList<PrixPlatStruct>? _prixPlats;
  List<PrixPlatStruct> get prixPlats =>
      (_prixPlats ?? LoggableList(const []))..logger = logger;
  set prixPlats(List<PrixPlatStruct>? val) {
    if (val != null) {
      _prixPlats = LoggableList(val);
    } else {
      _prixPlats = null;
    }
    debugLog();
  }

  void updatePrixPlats(Function(List<PrixPlatStruct>) updateFn) {
    updateFn(_prixPlats ??= LoggableList([]));
    debugLog();
  }

  bool hasPrixPlats() => _prixPlats != null;

  // "promotions" field.
  LoggableList<PromotionsStruct>? _promotions;
  List<PromotionsStruct> get promotions =>
      (_promotions ?? LoggableList(const []))..logger = logger;
  set promotions(List<PromotionsStruct>? val) {
    if (val != null) {
      _promotions = LoggableList(val);
    } else {
      _promotions = null;
    }
    debugLog();
  }

  void updatePromotions(Function(List<PromotionsStruct>) updateFn) {
    updateFn(_promotions ??= LoggableList([]));
    debugLog();
  }

  bool hasPromotions() => _promotions != null;

  static EtablissementStruct fromMap(Map<String, dynamic> data) =>
      EtablissementStruct(
        idEtablissement: castToType<int>(data['idEtablissement']),
        nomEtablissement: data['nomEtablissement'] as String?,
        adresseEtablissement: data['adresseEtablissement'] as String?,
        telephoneEtablissement: data['telephoneEtablissement'] as String?,
        emailEtablissement: data['emailEtablissement'] as String?,
        siteWebEtablissement: data['siteWebEtablissement'] as String?,
        imageProfilEtablissement: data['imageProfilEtablissement'] as String?,
        imagesGalerieEtablissement:
            data['imagesGalerieEtablissement'] as String?,
        descriptionEtablissement: data['descriptionEtablissement'] as String?,
        ouvertureEtablissement: data['ouvertureEtablissement'] as String?,
        latitudeEtablissement:
            castToType<double>(data['latitudeEtablissement']),
        longitudeEtablissement:
            castToType<double>(data['longitudeEtablissement']),
        parkingPrivee: data['parkingPrivee'] as bool?,
        nombreChambre: castToType<int>(data['nombreChambre']),
        nombreEtoile: castToType<int>(data['nombreEtoile']),
        categorieEtablissement:
            data['categorieEtablissement'] is CategorieEtablissementStruct
                ? data['categorieEtablissement']
                : CategorieEtablissementStruct.maybeFromMap(
                    data['categorieEtablissement']),
        region: data['region'] is RegionStruct
            ? data['region']
            : RegionStruct.maybeFromMap(data['region']),
        typesCuisine: getStructList(
          data['typesCuisine'],
          TypesCuisineStruct.fromMap,
        ),
        typeChambre: getStructList(
          data['typeChambre'],
          TypeChambreStruct.fromMap,
        ),
        prixMenus: getStructList(
          data['prixMenus'],
          PrixMenusStruct.fromMap,
        ),
        prixPlats: getStructList(
          data['prixPlats'],
          PrixPlatStruct.fromMap,
        ),
        promotions: getStructList(
          data['promotions'],
          PromotionsStruct.fromMap,
        ),
      );

  static EtablissementStruct? maybeFromMap(dynamic data) => data is Map
      ? EtablissementStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'idEtablissement': _idEtablissement,
        'nomEtablissement': _nomEtablissement,
        'adresseEtablissement': _adresseEtablissement,
        'telephoneEtablissement': _telephoneEtablissement,
        'emailEtablissement': _emailEtablissement,
        'siteWebEtablissement': _siteWebEtablissement,
        'imageProfilEtablissement': _imageProfilEtablissement,
        'imagesGalerieEtablissement': _imagesGalerieEtablissement,
        'descriptionEtablissement': _descriptionEtablissement,
        'ouvertureEtablissement': _ouvertureEtablissement,
        'latitudeEtablissement': _latitudeEtablissement,
        'longitudeEtablissement': _longitudeEtablissement,
        'parkingPrivee': _parkingPrivee,
        'nombreChambre': _nombreChambre,
        'nombreEtoile': _nombreEtoile,
        'categorieEtablissement': _categorieEtablissement?.toMap(),
        'region': _region?.toMap(),
        'typesCuisine': _typesCuisine?.map((e) => e.toMap()).toList(),
        'typeChambre': _typeChambre?.map((e) => e.toMap()).toList(),
        'prixMenus': _prixMenus?.map((e) => e.toMap()).toList(),
        'prixPlats': _prixPlats?.map((e) => e.toMap()).toList(),
        'promotions': _promotions?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'idEtablissement': serializeParam(
          _idEtablissement,
          ParamType.int,
        ),
        'nomEtablissement': serializeParam(
          _nomEtablissement,
          ParamType.String,
        ),
        'adresseEtablissement': serializeParam(
          _adresseEtablissement,
          ParamType.String,
        ),
        'telephoneEtablissement': serializeParam(
          _telephoneEtablissement,
          ParamType.String,
        ),
        'emailEtablissement': serializeParam(
          _emailEtablissement,
          ParamType.String,
        ),
        'siteWebEtablissement': serializeParam(
          _siteWebEtablissement,
          ParamType.String,
        ),
        'imageProfilEtablissement': serializeParam(
          _imageProfilEtablissement,
          ParamType.String,
        ),
        'imagesGalerieEtablissement': serializeParam(
          _imagesGalerieEtablissement,
          ParamType.String,
        ),
        'descriptionEtablissement': serializeParam(
          _descriptionEtablissement,
          ParamType.String,
        ),
        'ouvertureEtablissement': serializeParam(
          _ouvertureEtablissement,
          ParamType.String,
        ),
        'latitudeEtablissement': serializeParam(
          _latitudeEtablissement,
          ParamType.double,
        ),
        'longitudeEtablissement': serializeParam(
          _longitudeEtablissement,
          ParamType.double,
        ),
        'parkingPrivee': serializeParam(
          _parkingPrivee,
          ParamType.bool,
        ),
        'nombreChambre': serializeParam(
          _nombreChambre,
          ParamType.int,
        ),
        'nombreEtoile': serializeParam(
          _nombreEtoile,
          ParamType.int,
        ),
        'categorieEtablissement': serializeParam(
          _categorieEtablissement,
          ParamType.DataStruct,
        ),
        'region': serializeParam(
          _region,
          ParamType.DataStruct,
        ),
        'typesCuisine': serializeParam(
          _typesCuisine,
          ParamType.DataStruct,
          isList: true,
        ),
        'typeChambre': serializeParam(
          _typeChambre,
          ParamType.DataStruct,
          isList: true,
        ),
        'prixMenus': serializeParam(
          _prixMenus,
          ParamType.DataStruct,
          isList: true,
        ),
        'prixPlats': serializeParam(
          _prixPlats,
          ParamType.DataStruct,
          isList: true,
        ),
        'promotions': serializeParam(
          _promotions,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static EtablissementStruct fromSerializableMap(Map<String, dynamic> data) =>
      EtablissementStruct(
        idEtablissement: deserializeParam(
          data['idEtablissement'],
          ParamType.int,
          false,
        ),
        nomEtablissement: deserializeParam(
          data['nomEtablissement'],
          ParamType.String,
          false,
        ),
        adresseEtablissement: deserializeParam(
          data['adresseEtablissement'],
          ParamType.String,
          false,
        ),
        telephoneEtablissement: deserializeParam(
          data['telephoneEtablissement'],
          ParamType.String,
          false,
        ),
        emailEtablissement: deserializeParam(
          data['emailEtablissement'],
          ParamType.String,
          false,
        ),
        siteWebEtablissement: deserializeParam(
          data['siteWebEtablissement'],
          ParamType.String,
          false,
        ),
        imageProfilEtablissement: deserializeParam(
          data['imageProfilEtablissement'],
          ParamType.String,
          false,
        ),
        imagesGalerieEtablissement: deserializeParam(
          data['imagesGalerieEtablissement'],
          ParamType.String,
          false,
        ),
        descriptionEtablissement: deserializeParam(
          data['descriptionEtablissement'],
          ParamType.String,
          false,
        ),
        ouvertureEtablissement: deserializeParam(
          data['ouvertureEtablissement'],
          ParamType.String,
          false,
        ),
        latitudeEtablissement: deserializeParam(
          data['latitudeEtablissement'],
          ParamType.double,
          false,
        ),
        longitudeEtablissement: deserializeParam(
          data['longitudeEtablissement'],
          ParamType.double,
          false,
        ),
        parkingPrivee: deserializeParam(
          data['parkingPrivee'],
          ParamType.bool,
          false,
        ),
        nombreChambre: deserializeParam(
          data['nombreChambre'],
          ParamType.int,
          false,
        ),
        nombreEtoile: deserializeParam(
          data['nombreEtoile'],
          ParamType.int,
          false,
        ),
        categorieEtablissement: deserializeStructParam(
          data['categorieEtablissement'],
          ParamType.DataStruct,
          false,
          structBuilder: CategorieEtablissementStruct.fromSerializableMap,
        ),
        region: deserializeStructParam(
          data['region'],
          ParamType.DataStruct,
          false,
          structBuilder: RegionStruct.fromSerializableMap,
        ),
        typesCuisine: deserializeStructParam<TypesCuisineStruct>(
          data['typesCuisine'],
          ParamType.DataStruct,
          true,
          structBuilder: TypesCuisineStruct.fromSerializableMap,
        ),
        typeChambre: deserializeStructParam<TypeChambreStruct>(
          data['typeChambre'],
          ParamType.DataStruct,
          true,
          structBuilder: TypeChambreStruct.fromSerializableMap,
        ),
        prixMenus: deserializeStructParam<PrixMenusStruct>(
          data['prixMenus'],
          ParamType.DataStruct,
          true,
          structBuilder: PrixMenusStruct.fromSerializableMap,
        ),
        prixPlats: deserializeStructParam<PrixPlatStruct>(
          data['prixPlats'],
          ParamType.DataStruct,
          true,
          structBuilder: PrixPlatStruct.fromSerializableMap,
        ),
        promotions: deserializeStructParam<PromotionsStruct>(
          data['promotions'],
          ParamType.DataStruct,
          true,
          structBuilder: PromotionsStruct.fromSerializableMap,
        ),
      );
  @override
  Map<String, DebugDataField> toDebugSerializableMap() => {
        'idEtablissement': debugSerializeParam(
          idEtablissement,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
        'nomEtablissement': debugSerializeParam(
          nomEtablissement,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'adresseEtablissement': debugSerializeParam(
          adresseEtablissement,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'telephoneEtablissement': debugSerializeParam(
          telephoneEtablissement,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'emailEtablissement': debugSerializeParam(
          emailEtablissement,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'siteWebEtablissement': debugSerializeParam(
          siteWebEtablissement,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'imageProfilEtablissement': debugSerializeParam(
          imageProfilEtablissement,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'imagesGalerieEtablissement': debugSerializeParam(
          imagesGalerieEtablissement,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'descriptionEtablissement': debugSerializeParam(
          descriptionEtablissement,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'ouvertureEtablissement': debugSerializeParam(
          ouvertureEtablissement,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'latitudeEtablissement': debugSerializeParam(
          latitudeEtablissement,
          ParamType.double,
          name: 'double',
          nullable: false,
        ),
        'longitudeEtablissement': debugSerializeParam(
          longitudeEtablissement,
          ParamType.double,
          name: 'double',
          nullable: false,
        ),
        'parkingPrivee': debugSerializeParam(
          parkingPrivee,
          ParamType.bool,
          name: 'bool',
          nullable: false,
        ),
        'nombreChambre': debugSerializeParam(
          nombreChambre,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
        'nombreEtoile': debugSerializeParam(
          nombreEtoile,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
        'categorieEtablissement': debugSerializeParam(
          _categorieEtablissement,
          ParamType.DataStruct,
          name: 'CategorieEtablissement',
          nullable: false,
        ),
        'region': debugSerializeParam(
          _region,
          ParamType.DataStruct,
          name: 'Region',
          nullable: false,
        ),
        'typesCuisine': debugSerializeParam(
          _typesCuisine,
          ParamType.DataStruct,
          isList: true,
          name: 'TypesCuisine',
          nullable: false,
        ),
        'typeChambre': debugSerializeParam(
          _typeChambre,
          ParamType.DataStruct,
          isList: true,
          name: 'TypeChambre',
          nullable: false,
        ),
        'prixMenus': debugSerializeParam(
          _prixMenus,
          ParamType.DataStruct,
          isList: true,
          name: 'PrixMenus',
          nullable: false,
        ),
        'prixPlats': debugSerializeParam(
          _prixPlats,
          ParamType.DataStruct,
          isList: true,
          name: 'PrixPlat',
          nullable: false,
        ),
        'promotions': debugSerializeParam(
          _promotions,
          ParamType.DataStruct,
          isList: true,
          name: 'Promotions',
          nullable: false,
        ),
      };

  @override
  String toString() => 'EtablissementStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is EtablissementStruct &&
        idEtablissement == other.idEtablissement &&
        nomEtablissement == other.nomEtablissement &&
        adresseEtablissement == other.adresseEtablissement &&
        telephoneEtablissement == other.telephoneEtablissement &&
        emailEtablissement == other.emailEtablissement &&
        siteWebEtablissement == other.siteWebEtablissement &&
        imageProfilEtablissement == other.imageProfilEtablissement &&
        imagesGalerieEtablissement == other.imagesGalerieEtablissement &&
        descriptionEtablissement == other.descriptionEtablissement &&
        ouvertureEtablissement == other.ouvertureEtablissement &&
        latitudeEtablissement == other.latitudeEtablissement &&
        longitudeEtablissement == other.longitudeEtablissement &&
        parkingPrivee == other.parkingPrivee &&
        nombreChambre == other.nombreChambre &&
        nombreEtoile == other.nombreEtoile &&
        categorieEtablissement == other.categorieEtablissement &&
        region == other.region &&
        listEquality.equals(typesCuisine, other.typesCuisine) &&
        listEquality.equals(typeChambre, other.typeChambre) &&
        listEquality.equals(prixMenus, other.prixMenus) &&
        listEquality.equals(prixPlats, other.prixPlats) &&
        listEquality.equals(promotions, other.promotions);
  }

  @override
  int get hashCode => const ListEquality().hash([
        idEtablissement,
        nomEtablissement,
        adresseEtablissement,
        telephoneEtablissement,
        emailEtablissement,
        siteWebEtablissement,
        imageProfilEtablissement,
        imagesGalerieEtablissement,
        descriptionEtablissement,
        ouvertureEtablissement,
        latitudeEtablissement,
        longitudeEtablissement,
        parkingPrivee,
        nombreChambre,
        nombreEtoile,
        categorieEtablissement,
        region,
        typesCuisine,
        typeChambre,
        prixMenus,
        prixPlats,
        promotions
      ]);
}

EtablissementStruct createEtablissementStruct({
  int? idEtablissement,
  String? nomEtablissement,
  String? adresseEtablissement,
  String? telephoneEtablissement,
  String? emailEtablissement,
  String? siteWebEtablissement,
  String? imageProfilEtablissement,
  String? imagesGalerieEtablissement,
  String? descriptionEtablissement,
  String? ouvertureEtablissement,
  double? latitudeEtablissement,
  double? longitudeEtablissement,
  bool? parkingPrivee,
  int? nombreChambre,
  int? nombreEtoile,
  CategorieEtablissementStruct? categorieEtablissement,
  RegionStruct? region,
}) =>
    EtablissementStruct(
      idEtablissement: idEtablissement,
      nomEtablissement: nomEtablissement,
      adresseEtablissement: adresseEtablissement,
      telephoneEtablissement: telephoneEtablissement,
      emailEtablissement: emailEtablissement,
      siteWebEtablissement: siteWebEtablissement,
      imageProfilEtablissement: imageProfilEtablissement,
      imagesGalerieEtablissement: imagesGalerieEtablissement,
      descriptionEtablissement: descriptionEtablissement,
      ouvertureEtablissement: ouvertureEtablissement,
      latitudeEtablissement: latitudeEtablissement,
      longitudeEtablissement: longitudeEtablissement,
      parkingPrivee: parkingPrivee,
      nombreChambre: nombreChambre,
      nombreEtoile: nombreEtoile,
      categorieEtablissement:
          categorieEtablissement ?? CategorieEtablissementStruct(),
      region: region ?? RegionStruct(),
    );
