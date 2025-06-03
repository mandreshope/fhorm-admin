// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UtilisateurStruct extends BaseStruct {
  UtilisateurStruct({
    int? id,
    String? nomUtilisateur,
    String? motDePasse,
    String? imageProfil,
    String? email,
    String? prenom,
    String? nom,
    String? dateNaissance,
    bool? actif,
    List<LinkStruct>? links,
    RoleStruct? role,
  })  : _id = id,
        _nomUtilisateur = nomUtilisateur,
        _motDePasse = motDePasse,
        _imageProfil = imageProfil,
        _email = email,
        _prenom = prenom,
        _nom = nom,
        _dateNaissance = dateNaissance,
        _actif = actif,
        _links = links != null ? LoggableList(links) : null,
        _role = role;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) {
    _id = val;
    debugLog();
  }

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "nomUtilisateur" field.
  String? _nomUtilisateur;
  String get nomUtilisateur => _nomUtilisateur ?? '';
  set nomUtilisateur(String? val) {
    _nomUtilisateur = val;
    debugLog();
  }

  bool hasNomUtilisateur() => _nomUtilisateur != null;

  // "motDePasse" field.
  String? _motDePasse;
  String get motDePasse => _motDePasse ?? '';
  set motDePasse(String? val) {
    _motDePasse = val;
    debugLog();
  }

  bool hasMotDePasse() => _motDePasse != null;

  // "imageProfil" field.
  String? _imageProfil;
  String get imageProfil => _imageProfil ?? '';
  set imageProfil(String? val) {
    _imageProfil = val;
    debugLog();
  }

  bool hasImageProfil() => _imageProfil != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  set email(String? val) {
    _email = val;
    debugLog();
  }

  bool hasEmail() => _email != null;

  // "prenom" field.
  String? _prenom;
  String get prenom => _prenom ?? '';
  set prenom(String? val) {
    _prenom = val;
    debugLog();
  }

  bool hasPrenom() => _prenom != null;

  // "nom" field.
  String? _nom;
  String get nom => _nom ?? '';
  set nom(String? val) {
    _nom = val;
    debugLog();
  }

  bool hasNom() => _nom != null;

  // "dateNaissance" field.
  String? _dateNaissance;
  String get dateNaissance => _dateNaissance ?? '';
  set dateNaissance(String? val) {
    _dateNaissance = val;
    debugLog();
  }

  bool hasDateNaissance() => _dateNaissance != null;

  // "actif" field.
  bool? _actif;
  bool get actif => _actif ?? false;
  set actif(bool? val) {
    _actif = val;
    debugLog();
  }

  bool hasActif() => _actif != null;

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

  // "role" field.
  RoleStruct? _role;
  RoleStruct get role => (_role ?? RoleStruct())..logger = logger;
  set role(RoleStruct? val) {
    _role = val;
    debugLog();
  }

  void updateRole(Function(RoleStruct) updateFn) {
    updateFn(_role ??= RoleStruct());
    debugLog();
  }

  bool hasRole() => _role != null;

  static UtilisateurStruct fromMap(Map<String, dynamic> data) =>
      UtilisateurStruct(
        id: castToType<int>(data['id']),
        nomUtilisateur: data['nomUtilisateur'] as String?,
        motDePasse: data['motDePasse'] as String?,
        imageProfil: data['imageProfil'] as String?,
        email: data['email'] as String?,
        prenom: data['prenom'] as String?,
        nom: data['nom'] as String?,
        dateNaissance: data['dateNaissance'] as String?,
        actif: data['actif'] as bool?,
        links: getStructList(
          data['links'],
          LinkStruct.fromMap,
        ),
        role: data['role'] is RoleStruct
            ? data['role']
            : RoleStruct.maybeFromMap(data['role']),
      );

  static UtilisateurStruct? maybeFromMap(dynamic data) => data is Map
      ? UtilisateurStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'nomUtilisateur': _nomUtilisateur,
        'motDePasse': _motDePasse,
        'imageProfil': _imageProfil,
        'email': _email,
        'prenom': _prenom,
        'nom': _nom,
        'dateNaissance': _dateNaissance,
        'actif': _actif,
        'links': _links?.map((e) => e.toMap()).toList(),
        'role': _role?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'nomUtilisateur': serializeParam(
          _nomUtilisateur,
          ParamType.String,
        ),
        'motDePasse': serializeParam(
          _motDePasse,
          ParamType.String,
        ),
        'imageProfil': serializeParam(
          _imageProfil,
          ParamType.String,
        ),
        'email': serializeParam(
          _email,
          ParamType.String,
        ),
        'prenom': serializeParam(
          _prenom,
          ParamType.String,
        ),
        'nom': serializeParam(
          _nom,
          ParamType.String,
        ),
        'dateNaissance': serializeParam(
          _dateNaissance,
          ParamType.String,
        ),
        'actif': serializeParam(
          _actif,
          ParamType.bool,
        ),
        'links': serializeParam(
          _links,
          ParamType.DataStruct,
          isList: true,
        ),
        'role': serializeParam(
          _role,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static UtilisateurStruct fromSerializableMap(Map<String, dynamic> data) =>
      UtilisateurStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        nomUtilisateur: deserializeParam(
          data['nomUtilisateur'],
          ParamType.String,
          false,
        ),
        motDePasse: deserializeParam(
          data['motDePasse'],
          ParamType.String,
          false,
        ),
        imageProfil: deserializeParam(
          data['imageProfil'],
          ParamType.String,
          false,
        ),
        email: deserializeParam(
          data['email'],
          ParamType.String,
          false,
        ),
        prenom: deserializeParam(
          data['prenom'],
          ParamType.String,
          false,
        ),
        nom: deserializeParam(
          data['nom'],
          ParamType.String,
          false,
        ),
        dateNaissance: deserializeParam(
          data['dateNaissance'],
          ParamType.String,
          false,
        ),
        actif: deserializeParam(
          data['actif'],
          ParamType.bool,
          false,
        ),
        links: deserializeStructParam<LinkStruct>(
          data['links'],
          ParamType.DataStruct,
          true,
          structBuilder: LinkStruct.fromSerializableMap,
        ),
        role: deserializeStructParam(
          data['role'],
          ParamType.DataStruct,
          false,
          structBuilder: RoleStruct.fromSerializableMap,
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
        'nomUtilisateur': debugSerializeParam(
          nomUtilisateur,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'motDePasse': debugSerializeParam(
          motDePasse,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'imageProfil': debugSerializeParam(
          imageProfil,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'email': debugSerializeParam(
          email,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'prenom': debugSerializeParam(
          prenom,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'nom': debugSerializeParam(
          nom,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'dateNaissance': debugSerializeParam(
          dateNaissance,
          ParamType.String,
          name: 'String',
          nullable: false,
        ),
        'actif': debugSerializeParam(
          actif,
          ParamType.bool,
          name: 'bool',
          nullable: false,
        ),
        'links': debugSerializeParam(
          _links,
          ParamType.DataStruct,
          isList: true,
          name: 'Link',
          nullable: false,
        ),
        'role': debugSerializeParam(
          _role,
          ParamType.DataStruct,
          name: 'Role',
          nullable: false,
        ),
      };

  @override
  String toString() => 'UtilisateurStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is UtilisateurStruct &&
        id == other.id &&
        nomUtilisateur == other.nomUtilisateur &&
        motDePasse == other.motDePasse &&
        imageProfil == other.imageProfil &&
        email == other.email &&
        prenom == other.prenom &&
        nom == other.nom &&
        dateNaissance == other.dateNaissance &&
        actif == other.actif &&
        listEquality.equals(links, other.links) &&
        role == other.role;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        nomUtilisateur,
        motDePasse,
        imageProfil,
        email,
        prenom,
        nom,
        dateNaissance,
        actif,
        links,
        role
      ]);
}

UtilisateurStruct createUtilisateurStruct({
  int? id,
  String? nomUtilisateur,
  String? motDePasse,
  String? imageProfil,
  String? email,
  String? prenom,
  String? nom,
  String? dateNaissance,
  bool? actif,
  RoleStruct? role,
}) =>
    UtilisateurStruct(
      id: id,
      nomUtilisateur: nomUtilisateur,
      motDePasse: motDePasse,
      imageProfil: imageProfil,
      email: email,
      prenom: prenom,
      nom: nom,
      dateNaissance: dateNaissance,
      actif: actif,
      role: role ?? RoleStruct(),
    );
