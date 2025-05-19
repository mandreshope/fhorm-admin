import '/backend/schema/structs/index.dart';
import '/components/back_button/back_button_widget.dart';
import '/components/boolean_field_component/boolean_field_component_widget.dart';
import '/components/label_form/label_form_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/night_mode_button/night_mode_button_widget.dart';
import '/components/numeric_field_component/numeric_field_component_widget.dart';
import '/components/primary_button/primary_button_widget.dart';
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
import 'establishment_edit_page_widget.dart' show EstablishmentEditPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EstablishmentEditPageModel
    extends FlutterFlowModel<EstablishmentEditPageWidget> {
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

  PrixMenuStruct? _prixMenusState;
  set prixMenusState(PrixMenuStruct? value) {
    _prixMenusState = value;
    debugLogWidgetClass(this);
  }

  PrixMenuStruct? get prixMenusState =>
      _prixMenusState?..logger = () => debugLogWidgetClass(this);
  void updatePrixMenusStateStruct(Function(PrixMenuStruct) updateFn) {
    updateFn(prixMenusState ??= PrixMenuStruct());
    debugLogWidgetClass(this);
  }

  PrixPlatStruct? _prixPlatsState;
  set prixPlatsState(PrixPlatStruct? value) {
    _prixPlatsState = value;
    debugLogWidgetClass(this);
  }

  PrixPlatStruct? get prixPlatsState =>
      _prixPlatsState?..logger = () => debugLogWidgetClass(this);
  void updatePrixPlatsStateStruct(Function(PrixPlatStruct) updateFn) {
    updateFn(prixPlatsState ??= PrixPlatStruct());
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

  bool _loadingState = false;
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
  // Model for SiteTextFieldComponent.
  late TextFieldComponentModel siteTextFieldComponentModel;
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
    siteTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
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
    siteTextFieldComponentModel.textControllerValidator =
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
    siteTextFieldComponentModel.dispose();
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
        widgetParameters: {
          'id': debugSerializeParam(
            widget?.id,
            ParamType.int,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            searchReference:
                'reference=ShQKDAoCaWQSBjd4em9nd3IECAEgAVABWgJpZA==',
            name: 'int',
            nullable: true,
          )
        }.withoutNulls,
        localStates: {
          'photoProfileFile': debugSerializeParam(
            photoProfileFile,
            ParamType.FFUploadedFile,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            searchReference:
                'reference=QiEKGQoQcGhvdG9Qcm9maWxlRmlsZRIFYXhqdHlyBAgYIABQAVoQcGhvdG9Qcm9maWxlRmlsZWIVRXN0YWJsaXNobWVudEVkaXRQYWdl',
            name: 'FFUploadedFile',
            nullable: true,
          ),
          'galleryPhotos': debugSerializeParam(
            galleryPhotos,
            ParamType.FFUploadedFile,
            isList: true,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            searchReference:
                'reference=Qh4KFgoNZ2FsbGVyeVBob3RvcxIFdm90cXByBBICCBhQAVoNZ2FsbGVyeVBob3Rvc2IVRXN0YWJsaXNobWVudEVkaXRQYWdl',
            name: 'FFUploadedFile',
            nullable: false,
          ),
          'regionsState': debugSerializeParam(
            regionsState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            searchReference:
                'reference=QjIKFQoMcmVnaW9uc1N0YXRlEgUyY3AycXIZCBQqFRITCgpSZWdpb25QYWdlEgV5MHV3NFABWgxyZWdpb25zU3RhdGViFUVzdGFibGlzaG1lbnRFZGl0UGFnZQ==',
            name: 'RegionPage',
            nullable: true,
          ),
          'categoriesState': debugSerializeParam(
            categoriesState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            searchReference:
                'reference=QkUKGAoPY2F0ZWdvcmllc1N0YXRlEgVmbnU4b3IpCBQqJRIjChpDYXRlZ29yaWVFdGFibGlzc2VtZW50UGFnZRIFbzA2bzhQAVoPY2F0ZWdvcmllc1N0YXRlYhVFc3RhYmxpc2htZW50RWRpdFBhZ2U=',
            name: 'CategorieEtablissementPage',
            nullable: true,
          ),
          'typeChambresState': debugSerializeParam(
            typeChambresState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            searchReference:
                'reference=QjwKGgoRdHlwZUNoYW1icmVzU3RhdGUSBWxvNzF6ch4IFCoaEhgKD1R5cGVDaGFtYnJlUGFnZRIFY29jcjhQAVoRdHlwZUNoYW1icmVzU3RhdGViFUVzdGFibGlzaG1lbnRFZGl0UGFnZQ==',
            name: 'TypeChambrePage',
            nullable: true,
          ),
          'prixMenusState': debugSerializeParam(
            prixMenusState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            searchReference:
                'reference=QjIKFwoOcHJpeE1lbnVzU3RhdGUSBXYzMTdychcIFCoTEhEKCFByaXhNZW51EgVweWl6ZVABWg5wcml4TWVudXNTdGF0ZWIVRXN0YWJsaXNobWVudEVkaXRQYWdl',
            name: 'PrixMenu',
            nullable: true,
          ),
          'prixPlatsState': debugSerializeParam(
            prixPlatsState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            searchReference:
                'reference=QjIKFwoOcHJpeFBsYXRzU3RhdGUSBTBlOGIychcIFCoTEhEKCFByaXhQbGF0EgVnbjh0OFABWg5wcml4UGxhdHNTdGF0ZWIVRXN0YWJsaXNobWVudEVkaXRQYWdl',
            name: 'PrixPlat',
            nullable: true,
          ),
          'promotionsState': debugSerializeParam(
            promotionsState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            searchReference:
                'reference=QjgKGAoPcHJvbW90aW9uc1N0YXRlEgUybDUxaHIcCBQqGBIWCg1Qcm9tb3Rpb25QYWdlEgU1a3o1ZlABWg9wcm9tb3Rpb25zU3RhdGViFUVzdGFibGlzaG1lbnRFZGl0UGFnZQ==',
            name: 'PromotionPage',
            nullable: true,
          ),
          'typeCuisinesState': debugSerializeParam(
            typeCuisinesState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            searchReference:
                'reference=QjwKGgoRdHlwZUN1aXNpbmVzU3RhdGUSBXEwOGk4ch4IFCoaEhgKD1R5cGVDdWlzaW5lUGFnZRIFaW9zMGZQAVoRdHlwZUN1aXNpbmVzU3RhdGViFUVzdGFibGlzaG1lbnRFZGl0UGFnZQ==',
            name: 'TypeCuisinePage',
            nullable: true,
          ),
          'regionSelectedState': debugSerializeParam(
            regionSelectedState,
            ParamType.int,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            searchReference:
                'reference=QiIKHAoTcmVnaW9uU2VsZWN0ZWRTdGF0ZRIFYW90OHlyAggBUAFaE3JlZ2lvblNlbGVjdGVkU3RhdGViFUVzdGFibGlzaG1lbnRFZGl0UGFnZQ==',
            name: 'int',
            nullable: true,
          ),
          'categorieSelectedState': debugSerializeParam(
            categorieSelectedState,
            ParamType.int,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            searchReference:
                'reference=QiUKHwoWY2F0ZWdvcmllU2VsZWN0ZWRTdGF0ZRIFeTFha3NyAggBUAFaFmNhdGVnb3JpZVNlbGVjdGVkU3RhdGViFUVzdGFibGlzaG1lbnRFZGl0UGFnZQ==',
            name: 'int',
            nullable: true,
          ),
          'typeCuisineSelectedState': debugSerializeParam(
            typeCuisineSelectedState,
            ParamType.int,
            isList: true,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            searchReference:
                'reference=QikKIQoYdHlwZUN1aXNpbmVTZWxlY3RlZFN0YXRlEgU3aHB6a3IEEgIIAVABWhh0eXBlQ3Vpc2luZVNlbGVjdGVkU3RhdGViFUVzdGFibGlzaG1lbnRFZGl0UGFnZQ==',
            name: 'int',
            nullable: false,
          ),
          'typeChambreSelectedState': debugSerializeParam(
            typeChambreSelectedState,
            ParamType.int,
            isList: true,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            searchReference:
                'reference=QikKIQoYdHlwZUNoYW1icmVTZWxlY3RlZFN0YXRlEgVmbGl2eHIEEgIIAVABWhh0eXBlQ2hhbWJyZVNlbGVjdGVkU3RhdGViFUVzdGFibGlzaG1lbnRFZGl0UGFnZQ==',
            name: 'int',
            nullable: false,
          ),
          'promotionSelectedState': debugSerializeParam(
            promotionSelectedState,
            ParamType.int,
            isList: true,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            searchReference:
                'reference=QicKHwoWcHJvbW90aW9uU2VsZWN0ZWRTdGF0ZRIFZGRpZXZyBBICCAFQAVoWcHJvbW90aW9uU2VsZWN0ZWRTdGF0ZWIVRXN0YWJsaXNobWVudEVkaXRQYWdl',
            name: 'int',
            nullable: false,
          ),
          'loadingState': debugSerializeParam(
            loadingState,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            searchReference:
                'reference=QiYKFQoMbG9hZGluZ1N0YXRlEgVseWQ4aioHEgVmYWxzZXIECAUgAVABWgxsb2FkaW5nU3RhdGViFUVzdGFibGlzaG1lbnRFZGl0UGFnZQ==',
            name: 'bool',
            nullable: false,
          ),
          'establishmentState': debugSerializeParam(
            establishmentState,
            ParamType.DataStruct,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            searchReference:
                'reference=QjsKGwoSZXN0YWJsaXNobWVudFN0YXRlEgUwMXJ4NXIcCBQqGBIWCg1FdGFibGlzc2VtZW50EgVsbnRoMVABWhJlc3RhYmxpc2htZW50U3RhdGViFUVzdGFibGlzaG1lbnRFZGl0UGFnZQ==',
            name: 'Etablissement',
            nullable: true,
          )
        },
        widgetStates: {
          'prixMenuMinTextFieldText': debugSerializeParam(
            prixMenuMinTextFieldTextController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            name: 'String',
            nullable: true,
          ),
          'prixMenuMaxTextFieldText': debugSerializeParam(
            prixMenuMaxTextFieldTextController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            name: 'String',
            nullable: true,
          ),
          'prixPlatMinTextFieldText': debugSerializeParam(
            prixPlatMinTextFieldTextController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            name: 'String',
            nullable: true,
          ),
          'prixPlatMaxTextFieldText': debugSerializeParam(
            prixPlatMaxTextFieldTextController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
            name: 'String',
            nullable: true,
          )
        },
        actionOutputs: {
          'isValidate': debugSerializeParam(
            isValidate,
            ParamType.bool,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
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
          'siteTextFieldComponentModel (SiteTextFieldComponent)':
              siteTextFieldComponentModel?.toWidgetClassDebugData(),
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
            'https://app.flutterflow.io/project/fhormadmin-4nw0px/tab=uiBuilder&page=EstablishmentEditPage',
        searchReference:
            'reference=OhVFc3RhYmxpc2htZW50RWRpdFBhZ2VQAVoVRXN0YWJsaXNobWVudEVkaXRQYWdl',
        widgetClassName: 'EstablishmentEditPage',
      );
}
