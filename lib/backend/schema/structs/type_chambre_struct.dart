// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TypeChambreStruct extends BaseStruct {
  TypeChambreStruct({
    int? idTypeChambre,
    String? nomTypeChambre,
    String? descriptionTypeChambre,
    List<PrixChambresStruct>? prixChambres,
    String? imageTypeChambre,
    int? idEtablissement,
  })  : _idTypeChambre = idTypeChambre,
        _nomTypeChambre = nomTypeChambre,
        _descriptionTypeChambre = descriptionTypeChambre,
        _prixChambres =
            prixChambres != null ? LoggableList(prixChambres) : null,
        _imageTypeChambre = imageTypeChambre,
        _idEtablissement = idEtablissement;

  // "idTypeChambre" field.
  int? _idTypeChambre;
  int get idTypeChambre => _idTypeChambre ?? 0;
  set idTypeChambre(int? val) {
    _idTypeChambre = val;
    debugLog();
  }

  void incrementIdTypeChambre(int amount) =>
      idTypeChambre = idTypeChambre + amount;

  bool hasIdTypeChambre() => _idTypeChambre != null;

  // "nomTypeChambre" field.
  String? _nomTypeChambre;
  String get nomTypeChambre => _nomTypeChambre ?? '';
  set nomTypeChambre(String? val) {
    _nomTypeChambre = val;
    debugLog();
  }

  bool hasNomTypeChambre() => _nomTypeChambre != null;

  // "descriptionTypeChambre" field.
  String? _descriptionTypeChambre;
  String get descriptionTypeChambre => _descriptionTypeChambre ?? '';
  set descriptionTypeChambre(String? val) {
    _descriptionTypeChambre = val;
    debugLog();
  }

  bool hasDescriptionTypeChambre() => _descriptionTypeChambre != null;

  // "prixChambres" field.
  LoggableList<PrixChambresStruct>? _prixChambres;
  List<PrixChambresStruct> get prixChambres =>
      (_prixChambres ?? LoggableList(const []))..logger = logger;
  set prixChambres(List<PrixChambresStruct>? val) {
    if (val != null) {
      _prixChambres = LoggableList(val);
    } else {
      _prixChambres = null;
    }
    debugLog();
  }

  void updatePrixChambres(Function(List<PrixChambresStruct>) updateFn) {
    updateFn(_prixChambres ??= LoggableList([]));
    debugLog();
  }

  bool hasPrixChambres() => _prixChambres != null;

  // "imageTypeChambre" field.
  String? _imageTypeChambre;
  String get imageTypeChambre => _imageTypeChambre ?? '';
  set imageTypeChambre(String? val) {
    _imageTypeChambre = val;
    debugLog();
  }

  bool hasImageTypeChambre() => _imageTypeChambre != null;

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

  static TypeChambreStruct fromMap(Map<String, dynamic> data) =>
      TypeChambreStruct(
        idTypeChambre: castToType<int>(data['idTypeChambre']),
        nomTypeChambre: data['nomTypeChambre'] as String?,
        descriptionTypeChambre: data['descriptionTypeChambre'] as String?,
        prixChambres: getStructList(
          data['prixChambres'],
          PrixChambresStruct.fromMap,
        ),
        imageTypeChambre: data['imageTypeChambre'] as String?,
        idEtablissement: castToType<int>(data['idEtablissement']),
      );

  static TypeChambreStruct? maybeFromMap(dynamic data) => data is Map
      ? TypeChambreStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'idTypeChambre': _idTypeChambre,
        'nomTypeChambre': _nomTypeChambre,
        'descriptionTypeChambre': _descriptionTypeChambre,
        'prixChambres': _prixChambres?.map((e) => e.toMap()).toList(),
        'imageTypeChambre': _imageTypeChambre,
        'idEtablissement': _idEtablissement,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'idTypeChambre': serializeParam(
          _idTypeChambre,
          ParamType.int,
        ),
        'nomTypeChambre': serializeParam(
          _nomTypeChambre,
          ParamType.String,
        ),
        'descriptionTypeChambre': serializeParam(
          _descriptionTypeChambre,
          ParamType.String,
        ),
        'prixChambres': serializeParam(
          _prixChambres,
          ParamType.DataStruct,
          isList: true,
        ),
        'imageTypeChambre': serializeParam(
          _imageTypeChambre,
          ParamType.String,
        ),
        'idEtablissement': serializeParam(
          _idEtablissement,
          ParamType.int,
        ),
      }.withoutNulls;

  static TypeChambreStruct fromSerializableMap(Map<String, dynamic> data) =>
      TypeChambreStruct(
        idTypeChambre: deserializeParam(
          data['idTypeChambre'],
          ParamType.int,
          false,
        ),
        nomTypeChambre: deserializeParam(
          data['nomTypeChambre'],
          ParamType.String,
          false,
        ),
        descriptionTypeChambre: deserializeParam(
          data['descriptionTypeChambre'],
          ParamType.String,
          false,
        ),
        prixChambres: deserializeStructParam<PrixChambresStruct>(
          data['prixChambres'],
          ParamType.DataStruct,
          true,
          structBuilder: PrixChambresStruct.fromSerializableMap,
        ),
        imageTypeChambre: deserializeParam(
          data['imageTypeChambre'],
          ParamType.String,
          false,
        ),
        idEtablissement: deserializeParam(
          data['idEtablissement'],
          ParamType.int,
          false,
        ),
      );
  @override
  Map<String, DebugDataField> toDebugSerializableMap() => {
        'idTypeChambre': debugSerializeParam(
          idTypeChambre,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
        'nomTypeChambre': debugSerializeParam(
          nomTypeChambre,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'descriptionTypeChambre': debugSerializeParam(
          descriptionTypeChambre,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'prixChambres': debugSerializeParam(
          _prixChambres,
          ParamType.DataStruct,
          isList: true,
          name: 'PrixChambres',
          nullable: false,
        ),
        'imageTypeChambre': debugSerializeParam(
          imageTypeChambre,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'idEtablissement': debugSerializeParam(
          idEtablissement,
          ParamType.int,
          name: 'int',
          nullable: false,
        ),
      };

  @override
  String toString() => 'TypeChambreStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is TypeChambreStruct &&
        idTypeChambre == other.idTypeChambre &&
        nomTypeChambre == other.nomTypeChambre &&
        descriptionTypeChambre == other.descriptionTypeChambre &&
        listEquality.equals(prixChambres, other.prixChambres) &&
        imageTypeChambre == other.imageTypeChambre &&
        idEtablissement == other.idEtablissement;
  }

  @override
  int get hashCode => const ListEquality().hash([
        idTypeChambre,
        nomTypeChambre,
        descriptionTypeChambre,
        prixChambres,
        imageTypeChambre,
        idEtablissement
      ]);
}

TypeChambreStruct createTypeChambreStruct({
  int? idTypeChambre,
  String? nomTypeChambre,
  String? descriptionTypeChambre,
  String? imageTypeChambre,
  int? idEtablissement,
}) =>
    TypeChambreStruct(
      idTypeChambre: idTypeChambre,
      nomTypeChambre: nomTypeChambre,
      descriptionTypeChambre: descriptionTypeChambre,
      imageTypeChambre: imageTypeChambre,
      idEtablissement: idEtablissement,
    );
