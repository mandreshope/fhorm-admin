import '/backend/schema/structs/index.dart';
import '/components/back_button/back_button_widget.dart';
import '/components/boolean_field_component/boolean_field_component_widget.dart';
import '/components/label_form/label_form_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/night_mode_button/night_mode_button_widget.dart';
import '/components/numeric_field_component/numeric_field_component_widget.dart';
import '/components/primary_button/primary_button_widget.dart';
import '/components/site_web_field_component/site_web_field_component_widget.dart';
import '/components/text_field_component/text_field_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'establishment_add_page_widget.dart' show EstablishmentAddPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EstablishmentAddPageModel
    extends FlutterFlowModel<EstablishmentAddPageWidget> {
  ///  Local state fields for this page.

  FFUploadedFile? _photoProfileFile;
  set photoProfileFile(FFUploadedFile? value) {
    _photoProfileFile = value;
    debugLogWidgetClass(this);
  }

  FFUploadedFile? get photoProfileFile => _photoProfileFile;

  late LoggableList<FFUploadedFile> _galleryPhotos = LoggableList([]);
  set galleryPhotos(List<FFUploadedFile> value) {
    if (value != null) {
      _galleryPhotos = LoggableList(value);
    }

    debugLogWidgetClass(this);
  }

  List<FFUploadedFile> get galleryPhotos =>
      _galleryPhotos?..logger = () => debugLogWidgetClass(this);
  void addToGalleryPhotos(FFUploadedFile item) => galleryPhotos.add(item);
  void removeFromGalleryPhotos(FFUploadedFile item) =>
      galleryPhotos.remove(item);
  void removeAtIndexFromGalleryPhotos(int index) =>
      galleryPhotos.removeAt(index);
  void insertAtIndexInGalleryPhotos(int index, FFUploadedFile item) =>
      galleryPhotos.insert(index, item);
  void updateGalleryPhotosAtIndex(
          int index, Function(FFUploadedFile) updateFn) =>
      galleryPhotos[index] = updateFn(galleryPhotos[index]);

  RegionPageStruct? _regionsState;
  set regionsState(RegionPageStruct? value) {
    _regionsState = value;
    debugLogWidgetClass(this);
  }

  RegionPageStruct? get regionsState =>
      _regionsState?..logger = () => debugLogWidgetClass(this);
  void updateRegionsStateStruct(Function(RegionPageStruct) updateFn) {
    updateFn(regionsState ??= RegionPageStruct());
    debugLogWidgetClass(this);
  }

  CategorieEtablissementPageStruct? _categoriesState;
  set categoriesState(CategorieEtablissementPageStruct? value) {
    _categoriesState = value;
    debugLogWidgetClass(this);
  }

  CategorieEtablissementPageStruct? get categoriesState =>
      _categoriesState?..logger = () => debugLogWidgetClass(this);
  void updateCategoriesStateStruct(
      Function(CategorieEtablissementPageStruct) updateFn) {
    updateFn(categoriesState ??= CategorieEtablissementPageStruct());
    debugLogWidgetClass(this);
  }

  TypeChambrePageStruct? _typeChambresState;
  set typeChambresState(TypeChambrePageStruct? value) {
    _typeChambresState = value;
    debugLogWidgetClass(this);
  }

  TypeChambrePageStruct? get typeChambresState =>
      _typeChambresState?..logger = () => debugLogWidgetClass(this);
  void updateTypeChambresStateStruct(Function(TypeChambrePageStruct) updateFn) {
    updateFn(typeChambresState ??= TypeChambrePageStruct());
    debugLogWidgetClass(this);
  }

  PrixMenuPageStruct? _prixMenusState;
  set prixMenusState(PrixMenuPageStruct? value) {
    _prixMenusState = value;
    debugLogWidgetClass(this);
  }

  PrixMenuPageStruct? get prixMenusState =>
      _prixMenusState?..logger = () => debugLogWidgetClass(this);
  void updatePrixMenusStateStruct(Function(PrixMenuPageStruct) updateFn) {
    updateFn(prixMenusState ??= PrixMenuPageStruct());
    debugLogWidgetClass(this);
  }

  PrixPlatPageStruct? _prixPlatsState;
  set prixPlatsState(PrixPlatPageStruct? value) {
    _prixPlatsState = value;
    debugLogWidgetClass(this);
  }

  PrixPlatPageStruct? get prixPlatsState =>
      _prixPlatsState?..logger = () => debugLogWidgetClass(this);
  void updatePrixPlatsStateStruct(Function(PrixPlatPageStruct) updateFn) {
    updateFn(prixPlatsState ??= PrixPlatPageStruct());
    debugLogWidgetClass(this);
  }

  PromotionPageStruct? _promotionsState;
  set promotionsState(PromotionPageStruct? value) {
    _promotionsState = value;
    debugLogWidgetClass(this);
  }

  PromotionPageStruct? get promotionsState =>
      _promotionsState?..logger = () => debugLogWidgetClass(this);
  void updatePromotionsStateStruct(Function(PromotionPageStruct) updateFn) {
    updateFn(promotionsState ??= PromotionPageStruct());
    debugLogWidgetClass(this);
  }

  TypeCuisinePageStruct? _typeCuisinesState;
  set typeCuisinesState(TypeCuisinePageStruct? value) {
    _typeCuisinesState = value;
    debugLogWidgetClass(this);
  }

  TypeCuisinePageStruct? get typeCuisinesState =>
      _typeCuisinesState?..logger = () => debugLogWidgetClass(this);
  void updateTypeCuisinesStateStruct(Function(TypeCuisinePageStruct) updateFn) {
    updateFn(typeCuisinesState ??= TypeCuisinePageStruct());
    debugLogWidgetClass(this);
  }

  int? _regionSelectedState;
  set regionSelectedState(int? value) {
    _regionSelectedState = value;
    debugLogWidgetClass(this);
  }

  int? get regionSelectedState => _regionSelectedState;

  int? _categorieSelectedState;
  set categorieSelectedState(int? value) {
    _categorieSelectedState = value;
    debugLogWidgetClass(this);
  }

  int? get categorieSelectedState => _categorieSelectedState;

  late LoggableList<int> _typeCuisineSelectedState = LoggableList([]);
  set typeCuisineSelectedState(List<int> value) {
    if (value != null) {
      _typeCuisineSelectedState = LoggableList(value);
    }

    debugLogWidgetClass(this);
  }

  List<int> get typeCuisineSelectedState =>
      _typeCuisineSelectedState?..logger = () => debugLogWidgetClass(this);
  void addToTypeCuisineSelectedState(int item) =>
      typeCuisineSelectedState.add(item);
  void removeFromTypeCuisineSelectedState(int item) =>
      typeCuisineSelectedState.remove(item);
  void removeAtIndexFromTypeCuisineSelectedState(int index) =>
      typeCuisineSelectedState.removeAt(index);
  void insertAtIndexInTypeCuisineSelectedState(int index, int item) =>
      typeCuisineSelectedState.insert(index, item);
  void updateTypeCuisineSelectedStateAtIndex(
          int index, Function(int) updateFn) =>
      typeCuisineSelectedState[index] =
          updateFn(typeCuisineSelectedState[index]);

  late LoggableList<int> _typeChambreSelectedState = LoggableList([]);
  set typeChambreSelectedState(List<int> value) {
    if (value != null) {
      _typeChambreSelectedState = LoggableList(value);
    }

    debugLogWidgetClass(this);
  }

  List<int> get typeChambreSelectedState =>
      _typeChambreSelectedState?..logger = () => debugLogWidgetClass(this);
  void addToTypeChambreSelectedState(int item) =>
      typeChambreSelectedState.add(item);
  void removeFromTypeChambreSelectedState(int item) =>
      typeChambreSelectedState.remove(item);
  void removeAtIndexFromTypeChambreSelectedState(int index) =>
      typeChambreSelectedState.removeAt(index);
  void insertAtIndexInTypeChambreSelectedState(int index, int item) =>
      typeChambreSelectedState.insert(index, item);
  void updateTypeChambreSelectedStateAtIndex(
          int index, Function(int) updateFn) =>
      typeChambreSelectedState[index] =
          updateFn(typeChambreSelectedState[index]);

  late LoggableList<int> _prixMenuSelectedState = LoggableList([]);
  set prixMenuSelectedState(List<int> value) {
    if (value != null) {
      _prixMenuSelectedState = LoggableList(value);
    }

    debugLogWidgetClass(this);
  }

  List<int> get prixMenuSelectedState =>
      _prixMenuSelectedState?..logger = () => debugLogWidgetClass(this);
  void addToPrixMenuSelectedState(int item) => prixMenuSelectedState.add(item);
  void removeFromPrixMenuSelectedState(int item) =>
      prixMenuSelectedState.remove(item);
  void removeAtIndexFromPrixMenuSelectedState(int index) =>
      prixMenuSelectedState.removeAt(index);
  void insertAtIndexInPrixMenuSelectedState(int index, int item) =>
      prixMenuSelectedState.insert(index, item);
  void updatePrixMenuSelectedStateAtIndex(int index, Function(int) updateFn) =>
      prixMenuSelectedState[index] = updateFn(prixMenuSelectedState[index]);

  late LoggableList<int> _prixPlatSelectedState = LoggableList([]);
  set prixPlatSelectedState(List<int> value) {
    if (value != null) {
      _prixPlatSelectedState = LoggableList(value);
    }

    debugLogWidgetClass(this);
  }

  List<int> get prixPlatSelectedState =>
      _prixPlatSelectedState?..logger = () => debugLogWidgetClass(this);
  void addToPrixPlatSelectedState(int item) => prixPlatSelectedState.add(item);
  void removeFromPrixPlatSelectedState(int item) =>
      prixPlatSelectedState.remove(item);
  void removeAtIndexFromPrixPlatSelectedState(int index) =>
      prixPlatSelectedState.removeAt(index);
  void insertAtIndexInPrixPlatSelectedState(int index, int item) =>
      prixPlatSelectedState.insert(index, item);
  void updatePrixPlatSelectedStateAtIndex(int index, Function(int) updateFn) =>
      prixPlatSelectedState[index] = updateFn(prixPlatSelectedState[index]);

  late LoggableList<int> _promotionSelectedState = LoggableList([]);
  set promotionSelectedState(List<int> value) {
    if (value != null) {
      _promotionSelectedState = LoggableList(value);
    }

    debugLogWidgetClass(this);
  }

  List<int> get promotionSelectedState =>
      _promotionSelectedState?..logger = () => debugLogWidgetClass(this);
  void addToPromotionSelectedState(int item) =>
      promotionSelectedState.add(item);
  void removeFromPromotionSelectedState(int item) =>
      promotionSelectedState.remove(item);
  void removeAtIndexFromPromotionSelectedState(int index) =>
      promotionSelectedState.removeAt(index);
  void insertAtIndexInPromotionSelectedState(int index, int item) =>
      promotionSelectedState.insert(index, item);
  void updatePromotionSelectedStateAtIndex(int index, Function(int) updateFn) =>
      promotionSelectedState[index] = updateFn(promotionSelectedState[index]);

  bool _loadingState = true;
  set loadingState(bool value) {
    _loadingState = value;
    debugLogWidgetClass(this);
  }

  bool get loadingState => _loadingState;

  EtablissementStruct? _establishmentState;
  set establishmentState(EtablissementStruct? value) {
    _establishmentState = value;
    debugLogWidgetClass(this);
  }

  EtablissementStruct? get establishmentState =>
      _establishmentState?..logger = () => debugLogWidgetClass(this);
  void updateEstablishmentStateStruct(Function(EtablissementStruct) updateFn) {
    updateFn(establishmentState ??= EtablissementStruct());
    debugLogWidgetClass(this);
  }

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for NavBar component.
  late NavBarModel navBarModel;
  // Model for BackButton component.
  late BackButtonModel backButtonModel;
  // Model for NightModeButton component.
  late NightModeButtonModel nightModeButtonModel;
  // Model for PrimaryButton component.
  late PrimaryButtonModel primaryButtonModel;
  // Stores action output result for [Validate Form] action in PrimaryButton widget.
  bool? isValidate;
  // Model for NomTextFieldComponent.
  late TextFieldComponentModel nomTextFieldComponentModel;
  // Model for PhoneTextFieldComponent.
  late TextFieldComponentModel phoneTextFieldComponentModel;
  // Model for AdresseTextFieldComponent.
  late TextFieldComponentModel adresseTextFieldComponentModel;
  // Model for EmailTextFieldComponent.
  late TextFieldComponentModel emailTextFieldComponentModel;
  // Model for SiteWebFieldComponent component.
  late SiteWebFieldComponentModel siteWebFieldComponentModel;
  // Model for NbrChambreNumericFieldComponent.
  late NumericFieldComponentModel nbrChambreNumericFieldComponentModel;
  // Model for LatitudeNumericFieldComponent.
  late NumericFieldComponentModel latitudeNumericFieldComponentModel;
  // Model for LongitudeNumericFieldComponent.
  late NumericFieldComponentModel longitudeNumericFieldComponentModel;
  // Model for OuvertureTextFieldComponent.
  late TextFieldComponentModel ouvertureTextFieldComponentModel;
  // Model for DescriptionTextFieldComponent.
  late TextFieldComponentModel descriptionTextFieldComponentModel;
  // Model for NbrEtoileNumericFieldComponent.
  late NumericFieldComponentModel nbrEtoileNumericFieldComponentModel;
  // Model for ParkingPriveBooleanFieldComponent.
  late BooleanFieldComponentModel parkingPriveBooleanFieldComponentModel;
  bool isDataUploading1 = false;
  FFUploadedFile uploadedLocalFile1 =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  bool isDataUploading2 = false;
  FFUploadedFile uploadedLocalFile2 =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Model for LabelForm component.
  late LabelFormModel labelFormModel1;
  // Model for LabelForm component.
  late LabelFormModel labelFormModel2;
  // Model for LabelForm component.
  late LabelFormModel labelFormModel3;
  // Model for LabelForm component.
  late LabelFormModel labelFormModel4;
  // Model for LabelForm component.
  late LabelFormModel labelFormModel5;
  // State field(s) for PrixMenuMinTextField widget.
  FocusNode? prixMenuMinTextFieldFocusNode;
  TextEditingController? prixMenuMinTextFieldTextController;
  String? Function(BuildContext, String?)?
      prixMenuMinTextFieldTextControllerValidator;
  // State field(s) for PrixMenuMaxTextField widget.
  FocusNode? prixMenuMaxTextFieldFocusNode;
  TextEditingController? prixMenuMaxTextFieldTextController;
  String? Function(BuildContext, String?)?
      prixMenuMaxTextFieldTextControllerValidator;
  // Model for LabelForm component.
  late LabelFormModel labelFormModel6;
  // State field(s) for PrixPlatMinTextField widget.
  FocusNode? prixPlatMinTextFieldFocusNode;
  TextEditingController? prixPlatMinTextFieldTextController;
  String? Function(BuildContext, String?)?
      prixPlatMinTextFieldTextControllerValidator;
  // State field(s) for PrixPlatMaxTextField widget.
  FocusNode? prixPlatMaxTextFieldFocusNode;
  TextEditingController? prixPlatMaxTextFieldTextController;
  String? Function(BuildContext, String?)?
      prixPlatMaxTextFieldTextControllerValidator;
  // Model for LabelForm component.
  late LabelFormModel labelFormModel7;

  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());
    backButtonModel = createModel(context, () => BackButtonModel());
    nightModeButtonModel = createModel(context, () => NightModeButtonModel());
    primaryButtonModel = createModel(context, () => PrimaryButtonModel());
    nomTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    phoneTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    adresseTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    emailTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    siteWebFieldComponentModel =
        createModel(context, () => SiteWebFieldComponentModel());
    nbrChambreNumericFieldComponentModel =
        createModel(context, () => NumericFieldComponentModel());
    latitudeNumericFieldComponentModel =
        createModel(context, () => NumericFieldComponentModel());
    longitudeNumericFieldComponentModel =
        createModel(context, () => NumericFieldComponentModel());
    ouvertureTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    descriptionTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    nbrEtoileNumericFieldComponentModel =
        createModel(context, () => NumericFieldComponentModel());
    parkingPriveBooleanFieldComponentModel =
        createModel(context, () => BooleanFieldComponentModel());
    labelFormModel1 = createModel(context, () => LabelFormModel());
    labelFormModel2 = createModel(context, () => LabelFormModel());
    labelFormModel3 = createModel(context, () => LabelFormModel());
    labelFormModel4 = createModel(context, () => LabelFormModel());
    labelFormModel5 = createModel(context, () => LabelFormModel());
    labelFormModel6 = createModel(context, () => LabelFormModel());
    labelFormModel7 = createModel(context, () => LabelFormModel());
    nomTextFieldComponentModel.textControllerValidator =
        _formTextFieldValidator1;
    phoneTextFieldComponentModel.textControllerValidator =
        _formTextFieldValidator2;
    adresseTextFieldComponentModel.textControllerValidator =
        _formTextFieldValidator3;
    emailTextFieldComponentModel.textControllerValidator =
        _formTextFieldValidator4;
    siteWebFieldComponentModel.textControllerValidator =
        _formTextFieldValidator5;
    nbrChambreNumericFieldComponentModel.textControllerValidator =
        _formTextFieldValidator6;
    latitudeNumericFieldComponentModel.textControllerValidator =
        _formTextFieldValidator7;
    longitudeNumericFieldComponentModel.textControllerValidator =
        _formTextFieldValidator8;
    ouvertureTextFieldComponentModel.textControllerValidator =
        _formTextFieldValidator9;
    descriptionTextFieldComponentModel.textControllerValidator =
        _formTextFieldValidator10;
    nbrEtoileNumericFieldComponentModel.textControllerValidator =
        _formTextFieldValidator11;

    debugLogWidgetClass(this);
  }

  @override
  void dispose() {
    navBarModel.dispose();
    backButtonModel.dispose();
    nightModeButtonModel.dispose();
    primaryButtonModel.dispose();
    nomTextFieldComponentModel.dispose();
    phoneTextFieldComponentModel.dispose();
    adresseTextFieldComponentModel.dispose();
    emailTextFieldComponentModel.dispose();
    siteWebFieldComponentModel.dispose();
    nbrChambreNumericFieldComponentModel.dispose();
    latitudeNumericFieldComponentModel.dispose();
    longitudeNumericFieldComponentModel.dispose();
    ouvertureTextFieldComponentModel.dispose();
    descriptionTextFieldComponentModel.dispose();
    nbrEtoileNumericFieldComponentModel.dispose();
    parkingPriveBooleanFieldComponentModel.dispose();
    labelFormModel1.dispose();
    labelFormModel2.dispose();
    labelFormModel3.dispose();
    labelFormModel4.dispose();
    labelFormModel5.dispose();
    prixMenuMinTextFieldFocusNode?.dispose();
    prixMenuMinTextFieldTextController?.dispose();

    prixMenuMaxTextFieldFocusNode?.dispose();
    prixMenuMaxTextFieldTextController?.dispose();

    labelFormModel6.dispose();
    prixPlatMinTextFieldFocusNode?.dispose();
    prixPlatMinTextFieldTextController?.dispose();

    prixPlatMaxTextFieldFocusNode?.dispose();
    prixPlatMaxTextFieldTextController?.dispose();

    labelFormModel7.dispose();
  }

  /// Action blocks.
  Future addEtablissement(BuildContext context) async {
    if ((regionSelectedState != null) &&
        (categorieSelectedState != null) &&
        (photoProfileFile != null &&
            (photoProfileFile?.bytes?.isNotEmpty ?? false))) {
      await actions.addEtablissementApiAction(
        EtablissementStruct(
          nomEtablissement: nomTextFieldComponentModel.textController.text,
          adresseEtablissement:
              adresseTextFieldComponentModel.textController.text,
          telephoneEtablissement:
              phoneTextFieldComponentModel.textController.text,
          emailEtablissement: emailTextFieldComponentModel.textController.text,
          siteWebEtablissement: siteWebFieldComponentModel.textController.text,
          descriptionEtablissement:
              descriptionTextFieldComponentModel.textController.text,
          ouvertureEtablissement:
              ouvertureTextFieldComponentModel.textController.text,
          latitudeEtablissement: functions.toDoubleFunction(
              latitudeNumericFieldComponentModel.textController.text),
          longitudeEtablissement: functions.toDoubleFunction(
              longitudeNumericFieldComponentModel.textController.text),
          parkingPrivee: parkingPriveBooleanFieldComponentModel.switchValue,
          nombreChambre: functions.toIntFunction(
              nbrChambreNumericFieldComponentModel.textController.text),
          nombreEtoile: functions.toIntFunction(
              nbrEtoileNumericFieldComponentModel.textController.text),
          categorieEtablissement:
              functions.toCategorieFunction(categorieSelectedState),
          region: functions.toRegionFunction(regionSelectedState),
          typesCuisine: functions
              .toListCuisineFunction(typeCuisineSelectedState.toList()),
          typeChambre: functions
              .toListTypeChambreFunction(typeChambreSelectedState.toList()),
          prixMenu: PrixMenuStruct(
            montantMin: functions
                .toDoubleFunction(prixMenuMinTextFieldTextController.text),
            montantMax: functions
                .toDoubleFunction(prixMenuMaxTextFieldTextController.text),
          ),
          prixPlat: PrixPlatStruct(
            montantMin: functions
                .toDoubleFunction(prixPlatMinTextFieldTextController.text),
            montantMax: functions
                .toDoubleFunction(prixPlatMaxTextFieldTextController.text),
          ),
          promotions: functions
              .toListPromotionFunction(promotionSelectedState.toList()),
        ),
        photoProfileFile,
        galleryPhotos.toList(),
        () async {
          context.safePop();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Ajout d\'un établissement réussi',
                style: FlutterFlowTheme.of(context).bodySmall.override(
                      font: GoogleFonts.poppins(
                        fontWeight:
                            FlutterFlowTheme.of(context).bodySmall.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodySmall.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).info,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).bodySmall.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodySmall.fontStyle,
                    ),
              ),
              duration: Duration(milliseconds: 4000),
              backgroundColor: FlutterFlowTheme.of(context).success,
            ),
          );
        },
        (message) async {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                message!,
                style: FlutterFlowTheme.of(context).bodySmall.override(
                      font: GoogleFonts.poppins(
                        fontWeight:
                            FlutterFlowTheme.of(context).bodySmall.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodySmall.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).primaryText,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).bodySmall.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodySmall.fontStyle,
                    ),
              ),
              duration: Duration(milliseconds: 4000),
              backgroundColor: FlutterFlowTheme.of(context).secondary,
            ),
          );
        },
        typeCuisinesState,
        typeChambresState,
        promotionsState,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Veuillez remplir tous les champs obligatoires',
            style: FlutterFlowTheme.of(context).bodySmall.override(
                  font: GoogleFonts.poppins(
                    fontWeight:
                        FlutterFlowTheme.of(context).bodySmall.fontWeight,
                    fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).info,
                  letterSpacing: 0.0,
                  fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                ),
          ),
          duration: Duration(milliseconds: 4000),
          backgroundColor: FlutterFlowTheme.of(context).error,
        ),
      );
    }
  }

  /// Additional helper methods.

  String? _formTextFieldValidator1(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'hintText is required';
    }

    return null;
  }

  String? _formTextFieldValidator2(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'hintText is required';
    }

    return null;
  }

  String? _formTextFieldValidator3(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'hintText is required';
    }

    return null;
  }

  String? _formTextFieldValidator4(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'hintText is required';
    }

    return null;
  }

  String? _formTextFieldValidator5(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'hintText is required';
    }

    if (!RegExp(kTextValidatorWebsiteRegex).hasMatch(val)) {
      return 'Has to be a valid website.';
    }
    return null;
  }

  String? _formTextFieldValidator6(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'hintText is required';
    }

    return null;
  }

  String? _formTextFieldValidator7(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'hintText is required';
    }

    return null;
  }

  String? _formTextFieldValidator8(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'hintText is required';
    }

    return null;
  }

  String? _formTextFieldValidator9(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'hintText is required';
    }

    return null;
  }

  String? _formTextFieldValidator10(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'hintText is required';
    }

    return null;
  }

  String? _formTextFieldValidator11(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'hintText is required';
    }

    return null;
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        localStates: {
          'photoProfileFile': debugSerializeParam(
            photoProfileFile,
            ParamType.FFUploadedFile,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=QiEKGQoQcGhvdG9Qcm9maWxlRmlsZRIFYXhqdHlyBAgYIABQAVoQcGhvdG9Qcm9maWxlRmlsZWIURXN0YWJsaXNobWVudEFkZFBhZ2U=',
            name: 'FFUploadedFile',
            nullable: true,
          ),
          'galleryPhotos': debugSerializeParam(
            galleryPhotos,
            ParamType.FFUploadedFile,
            isList: true,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=Qh4KFgoNZ2FsbGVyeVBob3RvcxIFdm90cXByBBICCBhQAVoNZ2FsbGVyeVBob3Rvc2IURXN0YWJsaXNobWVudEFkZFBhZ2U=',
            name: 'FFUploadedFile',
            nullable: false,
          ),
          'regionsState': debugSerializeParam(
            regionsState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=QjIKFQoMcmVnaW9uc1N0YXRlEgUyY3AycXIZCBQqFRITCgpSZWdpb25QYWdlEgV5MHV3NFABWgxyZWdpb25zU3RhdGViFEVzdGFibGlzaG1lbnRBZGRQYWdl',
            name: 'RegionPage',
            nullable: true,
          ),
          'categoriesState': debugSerializeParam(
            categoriesState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=QkUKGAoPY2F0ZWdvcmllc1N0YXRlEgVmbnU4b3IpCBQqJRIjChpDYXRlZ29yaWVFdGFibGlzc2VtZW50UGFnZRIFbzA2bzhQAVoPY2F0ZWdvcmllc1N0YXRlYhRFc3RhYmxpc2htZW50QWRkUGFnZQ==',
            name: 'CategorieEtablissementPage',
            nullable: true,
          ),
          'typeChambresState': debugSerializeParam(
            typeChambresState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=QjwKGgoRdHlwZUNoYW1icmVzU3RhdGUSBWxvNzF6ch4IFCoaEhgKD1R5cGVDaGFtYnJlUGFnZRIFY29jcjhQAVoRdHlwZUNoYW1icmVzU3RhdGViFEVzdGFibGlzaG1lbnRBZGRQYWdl',
            name: 'TypeChambrePage',
            nullable: true,
          ),
          'prixMenusState': debugSerializeParam(
            prixMenusState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=QjYKFwoOcHJpeE1lbnVzU3RhdGUSBXYzMTdychsIFCoXEhUKDFByaXhNZW51UGFnZRIFdWZzdGlQAVoOcHJpeE1lbnVzU3RhdGViFEVzdGFibGlzaG1lbnRBZGRQYWdl',
            name: 'PrixMenuPage',
            nullable: true,
          ),
          'prixPlatsState': debugSerializeParam(
            prixPlatsState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=QjYKFwoOcHJpeFBsYXRzU3RhdGUSBTBlOGIychsIFCoXEhUKDFByaXhQbGF0UGFnZRIFbm1lMW9QAVoOcHJpeFBsYXRzU3RhdGViFEVzdGFibGlzaG1lbnRBZGRQYWdl',
            name: 'PrixPlatPage',
            nullable: true,
          ),
          'promotionsState': debugSerializeParam(
            promotionsState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=QjgKGAoPcHJvbW90aW9uc1N0YXRlEgUybDUxaHIcCBQqGBIWCg1Qcm9tb3Rpb25QYWdlEgU1a3o1ZlABWg9wcm9tb3Rpb25zU3RhdGViFEVzdGFibGlzaG1lbnRBZGRQYWdl',
            name: 'PromotionPage',
            nullable: true,
          ),
          'typeCuisinesState': debugSerializeParam(
            typeCuisinesState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=QjwKGgoRdHlwZUN1aXNpbmVzU3RhdGUSBXEwOGk4ch4IFCoaEhgKD1R5cGVDdWlzaW5lUGFnZRIFaW9zMGZQAVoRdHlwZUN1aXNpbmVzU3RhdGViFEVzdGFibGlzaG1lbnRBZGRQYWdl',
            name: 'TypeCuisinePage',
            nullable: true,
          ),
          'regionSelectedState': debugSerializeParam(
            regionSelectedState,
            ParamType.int,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=QiIKHAoTcmVnaW9uU2VsZWN0ZWRTdGF0ZRIFYW90OHlyAggBUAFaE3JlZ2lvblNlbGVjdGVkU3RhdGViFEVzdGFibGlzaG1lbnRBZGRQYWdl',
            name: 'int',
            nullable: true,
          ),
          'categorieSelectedState': debugSerializeParam(
            categorieSelectedState,
            ParamType.int,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=QiUKHwoWY2F0ZWdvcmllU2VsZWN0ZWRTdGF0ZRIFeTFha3NyAggBUAFaFmNhdGVnb3JpZVNlbGVjdGVkU3RhdGViFEVzdGFibGlzaG1lbnRBZGRQYWdl',
            name: 'int',
            nullable: true,
          ),
          'typeCuisineSelectedState': debugSerializeParam(
            typeCuisineSelectedState,
            ParamType.int,
            isList: true,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=QikKIQoYdHlwZUN1aXNpbmVTZWxlY3RlZFN0YXRlEgU3aHB6a3IEEgIIAVABWhh0eXBlQ3Vpc2luZVNlbGVjdGVkU3RhdGViFEVzdGFibGlzaG1lbnRBZGRQYWdl',
            name: 'int',
            nullable: false,
          ),
          'typeChambreSelectedState': debugSerializeParam(
            typeChambreSelectedState,
            ParamType.int,
            isList: true,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=QikKIQoYdHlwZUNoYW1icmVTZWxlY3RlZFN0YXRlEgVmbGl2eHIEEgIIAVABWhh0eXBlQ2hhbWJyZVNlbGVjdGVkU3RhdGViFEVzdGFibGlzaG1lbnRBZGRQYWdl',
            name: 'int',
            nullable: false,
          ),
          'prixMenuSelectedState': debugSerializeParam(
            prixMenuSelectedState,
            ParamType.int,
            isList: true,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=QiYKHgoVcHJpeE1lbnVTZWxlY3RlZFN0YXRlEgUyajl6ZnIEEgIIAVABWhVwcml4TWVudVNlbGVjdGVkU3RhdGViFEVzdGFibGlzaG1lbnRBZGRQYWdl',
            name: 'int',
            nullable: false,
          ),
          'prixPlatSelectedState': debugSerializeParam(
            prixPlatSelectedState,
            ParamType.int,
            isList: true,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=QiYKHgoVcHJpeFBsYXRTZWxlY3RlZFN0YXRlEgV1OTUwMnIEEgIIAVABWhVwcml4UGxhdFNlbGVjdGVkU3RhdGViFEVzdGFibGlzaG1lbnRBZGRQYWdl',
            name: 'int',
            nullable: false,
          ),
          'promotionSelectedState': debugSerializeParam(
            promotionSelectedState,
            ParamType.int,
            isList: true,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=QicKHwoWcHJvbW90aW9uU2VsZWN0ZWRTdGF0ZRIFZGRpZXZyBBICCAFQAVoWcHJvbW90aW9uU2VsZWN0ZWRTdGF0ZWIURXN0YWJsaXNobWVudEFkZFBhZ2U=',
            name: 'int',
            nullable: false,
          ),
          'loadingState': debugSerializeParam(
            loadingState,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=QiYKFQoMbG9hZGluZ1N0YXRlEgVuaHFzZCoHEgVmYWxzZXIECAUgAVABWgxsb2FkaW5nU3RhdGViFEVzdGFibGlzaG1lbnRBZGRQYWdl',
            name: 'bool',
            nullable: false,
          ),
          'establishmentState': debugSerializeParam(
            establishmentState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=QjsKGwoSZXN0YWJsaXNobWVudFN0YXRlEgV1ZWd5N3IcCBQqGBIWCg1FdGFibGlzc2VtZW50EgVsbnRoMVABWhJlc3RhYmxpc2htZW50U3RhdGViFEVzdGFibGlzaG1lbnRBZGRQYWdl',
            name: 'Etablissement',
            nullable: true,
          )
        },
        widgetStates: {
          'prixMenuMinTextFieldText': debugSerializeParam(
            prixMenuMinTextFieldTextController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            name: 'String',
            nullable: true,
          ),
          'prixMenuMaxTextFieldText': debugSerializeParam(
            prixMenuMaxTextFieldTextController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            name: 'String',
            nullable: true,
          ),
          'prixPlatMinTextFieldText': debugSerializeParam(
            prixPlatMinTextFieldTextController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            name: 'String',
            nullable: true,
          ),
          'prixPlatMaxTextFieldText': debugSerializeParam(
            prixPlatMaxTextFieldTextController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            name: 'String',
            nullable: true,
          )
        },
        actionOutputs: {
          'isValidate': debugSerializeParam(
            isValidate,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            name: 'bool',
            nullable: true,
          )
        },
        generatorVariables: debugGeneratorVariables,
        backendQueries: debugBackendQueries,
        componentStates: {
          'navBarModel (NavBar)': navBarModel?.toWidgetClassDebugData(),
          'backButtonModel (BackButton)':
              backButtonModel?.toWidgetClassDebugData(),
          'nightModeButtonModel (NightModeButton)':
              nightModeButtonModel?.toWidgetClassDebugData(),
          'primaryButtonModel (PrimaryButton)':
              primaryButtonModel?.toWidgetClassDebugData(),
          'nomTextFieldComponentModel (NomTextFieldComponent)':
              nomTextFieldComponentModel?.toWidgetClassDebugData(),
          'phoneTextFieldComponentModel (PhoneTextFieldComponent)':
              phoneTextFieldComponentModel?.toWidgetClassDebugData(),
          'adresseTextFieldComponentModel (AdresseTextFieldComponent)':
              adresseTextFieldComponentModel?.toWidgetClassDebugData(),
          'emailTextFieldComponentModel (EmailTextFieldComponent)':
              emailTextFieldComponentModel?.toWidgetClassDebugData(),
          'siteWebFieldComponentModel (SiteWebFieldComponent)':
              siteWebFieldComponentModel?.toWidgetClassDebugData(),
          'nbrChambreNumericFieldComponentModel (NbrChambreNumericFieldComponent)':
              nbrChambreNumericFieldComponentModel?.toWidgetClassDebugData(),
          'latitudeNumericFieldComponentModel (LatitudeNumericFieldComponent)':
              latitudeNumericFieldComponentModel?.toWidgetClassDebugData(),
          'longitudeNumericFieldComponentModel (LongitudeNumericFieldComponent)':
              longitudeNumericFieldComponentModel?.toWidgetClassDebugData(),
          'ouvertureTextFieldComponentModel (OuvertureTextFieldComponent)':
              ouvertureTextFieldComponentModel?.toWidgetClassDebugData(),
          'descriptionTextFieldComponentModel (DescriptionTextFieldComponent)':
              descriptionTextFieldComponentModel?.toWidgetClassDebugData(),
          'nbrEtoileNumericFieldComponentModel (NbrEtoileNumericFieldComponent)':
              nbrEtoileNumericFieldComponentModel?.toWidgetClassDebugData(),
          'parkingPriveBooleanFieldComponentModel (ParkingPriveBooleanFieldComponent)':
              parkingPriveBooleanFieldComponentModel?.toWidgetClassDebugData(),
          'labelFormModel1 (LabelForm)':
              labelFormModel1?.toWidgetClassDebugData(),
          'labelFormModel2 (LabelForm)':
              labelFormModel2?.toWidgetClassDebugData(),
          'labelFormModel3 (LabelForm)':
              labelFormModel3?.toWidgetClassDebugData(),
          'labelFormModel4 (LabelForm)':
              labelFormModel4?.toWidgetClassDebugData(),
          'labelFormModel5 (LabelForm)':
              labelFormModel5?.toWidgetClassDebugData(),
          'labelFormModel6 (LabelForm)':
              labelFormModel6?.toWidgetClassDebugData(),
          'labelFormModel7 (LabelForm)':
              labelFormModel7?.toWidgetClassDebugData(),
          ...widgetBuilderComponents.map(
            (key, value) => MapEntry(
              key,
              value.toWidgetClassDebugData(),
            ),
          ),
        }.withoutNulls,
        link:
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=EstablishmentAddPage',
        searchReference:
            'reference=OhRFc3RhYmxpc2htZW50QWRkUGFnZVABWhRFc3RhYmxpc2htZW50QWRkUGFnZQ==',
        widgetClassName: 'EstablishmentAddPage',
      );
}
