import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/components/back_button/back_button_widget.dart';
import '/components/boolean_field_component/boolean_field_component_widget.dart';
import '/components/dropdown_field_component/dropdown_field_component_widget.dart';
import '/components/dropdown_multi_select_field_component/dropdown_multi_select_field_component_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/text_field_component/text_field_component_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:math';
import 'dart:ui';
import 'establishment_add_page_widget.dart' show EstablishmentAddPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EstablishmentAddPageModel
    extends FlutterFlowModel<EstablishmentAddPageWidget> {
  ///  Local state fields for this page.

  late LoggableList<EtablissementStruct> _establishmentsState =
      LoggableList([]);
  set establishmentsState(List<EtablissementStruct> value) {
    if (value != null) {
      _establishmentsState = LoggableList(value);
    }

    debugLogWidgetClass(this);
  }

  List<EtablissementStruct> get establishmentsState =>
      _establishmentsState?..logger = () => debugLogWidgetClass(this);
  void addToEstablishmentsState(EtablissementStruct item) =>
      establishmentsState.add(item);
  void removeFromEstablishmentsState(EtablissementStruct item) =>
      establishmentsState.remove(item);
  void removeAtIndexFromEstablishmentsState(int index) =>
      establishmentsState.removeAt(index);
  void insertAtIndexInEstablishmentsState(
          int index, EtablissementStruct item) =>
      establishmentsState.insert(index, item);
  void updateEstablishmentsStateAtIndex(
          int index, Function(EtablissementStruct) updateFn) =>
      establishmentsState[index] = updateFn(establishmentsState[index]);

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

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - API (getEstablishments)] action in EstablishmentAddPage widget.
  ApiCallResponse? _apiResultEstablishments;
  set apiResultEstablishments(ApiCallResponse? value) {
    _apiResultEstablishments = value;
    debugLogWidgetClass(this);
  }

  ApiCallResponse? get apiResultEstablishments => _apiResultEstablishments;

  // Model for NavBar component.
  late NavBarModel navBarModel;
  // Model for BackButton component.
  late BackButtonModel backButtonModel;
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
  // Model for NbrChambreTextFieldComponent.
  late TextFieldComponentModel nbrChambreTextFieldComponentModel;
  // Model for LatitudeTextFieldComponent.
  late TextFieldComponentModel latitudeTextFieldComponentModel;
  // Model for LongitudeTextFieldComponent.
  late TextFieldComponentModel longitudeTextFieldComponentModel;
  // Model for OuvertureTextFieldComponent.
  late TextFieldComponentModel ouvertureTextFieldComponentModel;
  // Model for DescriptionTextFieldComponent.
  late TextFieldComponentModel descriptionTextFieldComponentModel;
  // Model for NbrEtoileTextFieldComponent.
  late TextFieldComponentModel nbrEtoileTextFieldComponentModel;
  // Model for BooleanFieldComponent component.
  late BooleanFieldComponentModel booleanFieldComponentModel;
  bool isDataUploading1 = false;
  FFUploadedFile uploadedLocalFile1 =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  bool isDataUploading2 = false;
  FFUploadedFile uploadedLocalFile2 =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Model for DropdownFieldComponent component.
  late DropdownFieldComponentModel dropdownFieldComponentModel1;
  // Model for DropdownFieldComponent component.
  late DropdownFieldComponentModel dropdownFieldComponentModel2;
  // Model for DropdownMultiSelectFieldComponent component.
  late DropdownMultiSelectFieldComponentModel
      dropdownMultiSelectFieldComponentModel1;
  // Model for DropdownMultiSelectFieldComponent component.
  late DropdownMultiSelectFieldComponentModel
      dropdownMultiSelectFieldComponentModel2;
  // Model for DropdownMultiSelectFieldComponent component.
  late DropdownMultiSelectFieldComponentModel
      dropdownMultiSelectFieldComponentModel3;
  // Model for DropdownMultiSelectFieldComponent component.
  late DropdownMultiSelectFieldComponentModel
      dropdownMultiSelectFieldComponentModel4;
  // Model for DropdownMultiSelectFieldComponent component.
  late DropdownMultiSelectFieldComponentModel
      dropdownMultiSelectFieldComponentModel5;
  // Model for DropdownMultiSelectFieldComponent component.
  late DropdownMultiSelectFieldComponentModel
      dropdownMultiSelectFieldComponentModel6;

  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());
    backButtonModel = createModel(context, () => BackButtonModel());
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
    nbrChambreTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    latitudeTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    longitudeTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    ouvertureTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    descriptionTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    nbrEtoileTextFieldComponentModel =
        createModel(context, () => TextFieldComponentModel());
    booleanFieldComponentModel =
        createModel(context, () => BooleanFieldComponentModel());
    dropdownFieldComponentModel1 =
        createModel(context, () => DropdownFieldComponentModel());
    dropdownFieldComponentModel2 =
        createModel(context, () => DropdownFieldComponentModel());
    dropdownMultiSelectFieldComponentModel1 =
        createModel(context, () => DropdownMultiSelectFieldComponentModel());
    dropdownMultiSelectFieldComponentModel2 =
        createModel(context, () => DropdownMultiSelectFieldComponentModel());
    dropdownMultiSelectFieldComponentModel3 =
        createModel(context, () => DropdownMultiSelectFieldComponentModel());
    dropdownMultiSelectFieldComponentModel4 =
        createModel(context, () => DropdownMultiSelectFieldComponentModel());
    dropdownMultiSelectFieldComponentModel5 =
        createModel(context, () => DropdownMultiSelectFieldComponentModel());
    dropdownMultiSelectFieldComponentModel6 =
        createModel(context, () => DropdownMultiSelectFieldComponentModel());

    debugLogWidgetClass(this);
  }

  @override
  void dispose() {
    navBarModel.dispose();
    backButtonModel.dispose();
    nomTextFieldComponentModel.dispose();
    phoneTextFieldComponentModel.dispose();
    adresseTextFieldComponentModel.dispose();
    emailTextFieldComponentModel.dispose();
    siteTextFieldComponentModel.dispose();
    nbrChambreTextFieldComponentModel.dispose();
    latitudeTextFieldComponentModel.dispose();
    longitudeTextFieldComponentModel.dispose();
    ouvertureTextFieldComponentModel.dispose();
    descriptionTextFieldComponentModel.dispose();
    nbrEtoileTextFieldComponentModel.dispose();
    booleanFieldComponentModel.dispose();
    dropdownFieldComponentModel1.dispose();
    dropdownFieldComponentModel2.dispose();
    dropdownMultiSelectFieldComponentModel1.dispose();
    dropdownMultiSelectFieldComponentModel2.dispose();
    dropdownMultiSelectFieldComponentModel3.dispose();
    dropdownMultiSelectFieldComponentModel4.dispose();
    dropdownMultiSelectFieldComponentModel5.dispose();
    dropdownMultiSelectFieldComponentModel6.dispose();
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        localStates: {
          'establishmentsState': debugSerializeParam(
            establishmentsState,
            ParamType.DataStruct,
            isList: true,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            searchReference:
                'reference=Qj4KHAoTZXN0YWJsaXNobWVudHNTdGF0ZRIFcWk2YjFyHhICCBQqGBIWCg1FdGFibGlzc2VtZW50EgVsbnRoMVABWhNlc3RhYmxpc2htZW50c1N0YXRlYhRFc3RhYmxpc2htZW50QWRkUGFnZQ==',
            name: 'Etablissement',
            nullable: false,
          ),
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
          )
        },
        actionOutputs: {
          'apiResultEstablishments': debugSerializeParam(
            apiResultEstablishments,
            ParamType.ApiResponse,
            link:
                'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
            name: 'ApiCallResponse',
            nullable: true,
          )
        },
        generatorVariables: debugGeneratorVariables,
        backendQueries: debugBackendQueries,
        componentStates: {
          'navBarModel (NavBar)': navBarModel?.toWidgetClassDebugData(),
          'backButtonModel (BackButton)':
              backButtonModel?.toWidgetClassDebugData(),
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
          'nbrChambreTextFieldComponentModel (NbrChambreTextFieldComponent)':
              nbrChambreTextFieldComponentModel?.toWidgetClassDebugData(),
          'latitudeTextFieldComponentModel (LatitudeTextFieldComponent)':
              latitudeTextFieldComponentModel?.toWidgetClassDebugData(),
          'longitudeTextFieldComponentModel (LongitudeTextFieldComponent)':
              longitudeTextFieldComponentModel?.toWidgetClassDebugData(),
          'ouvertureTextFieldComponentModel (OuvertureTextFieldComponent)':
              ouvertureTextFieldComponentModel?.toWidgetClassDebugData(),
          'descriptionTextFieldComponentModel (DescriptionTextFieldComponent)':
              descriptionTextFieldComponentModel?.toWidgetClassDebugData(),
          'nbrEtoileTextFieldComponentModel (NbrEtoileTextFieldComponent)':
              nbrEtoileTextFieldComponentModel?.toWidgetClassDebugData(),
          'booleanFieldComponentModel (BooleanFieldComponent)':
              booleanFieldComponentModel?.toWidgetClassDebugData(),
          'dropdownFieldComponentModel1 (DropdownFieldComponent)':
              dropdownFieldComponentModel1?.toWidgetClassDebugData(),
          'dropdownFieldComponentModel2 (DropdownFieldComponent)':
              dropdownFieldComponentModel2?.toWidgetClassDebugData(),
          'dropdownMultiSelectFieldComponentModel1 (DropdownMultiSelectFieldComponent)':
              dropdownMultiSelectFieldComponentModel1?.toWidgetClassDebugData(),
          'dropdownMultiSelectFieldComponentModel2 (DropdownMultiSelectFieldComponent)':
              dropdownMultiSelectFieldComponentModel2?.toWidgetClassDebugData(),
          'dropdownMultiSelectFieldComponentModel3 (DropdownMultiSelectFieldComponent)':
              dropdownMultiSelectFieldComponentModel3?.toWidgetClassDebugData(),
          'dropdownMultiSelectFieldComponentModel4 (DropdownMultiSelectFieldComponent)':
              dropdownMultiSelectFieldComponentModel4?.toWidgetClassDebugData(),
          'dropdownMultiSelectFieldComponentModel5 (DropdownMultiSelectFieldComponent)':
              dropdownMultiSelectFieldComponentModel5?.toWidgetClassDebugData(),
          'dropdownMultiSelectFieldComponentModel6 (DropdownMultiSelectFieldComponent)':
              dropdownMultiSelectFieldComponentModel6?.toWidgetClassDebugData(),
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
