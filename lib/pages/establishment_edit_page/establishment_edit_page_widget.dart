import '/backend/schema/structs/index.dart';
import '/components/back_button/back_button_widget.dart';
import '/components/boolean_field_component/boolean_field_component_widget.dart';
import '/components/label_form/label_form_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/night_mode_button/night_mode_button_widget.dart';
import '/components/numeric_field_component/numeric_field_component_widget.dart';
import '/components/primary_button/primary_button_widget.dart';
import '/components/secondary_button/secondary_button_widget.dart';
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
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'establishment_edit_page_model.dart';
export 'establishment_edit_page_model.dart';

class EstablishmentEditPageWidget extends StatefulWidget {
  const EstablishmentEditPageWidget({
    super.key,
    required this.id,
  });

  final int? id;

  static String routeName = 'EstablishmentEditPage';
  static String routePath = '/establishmentEditPage';

  @override
  State<EstablishmentEditPageWidget> createState() =>
      _EstablishmentEditPageWidgetState();
}

class _EstablishmentEditPageWidgetState
    extends State<EstablishmentEditPageWidget> with RouteAware {
  late EstablishmentEditPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EstablishmentEditPageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (FFAppState().token != null && FFAppState().token != '') {
        _model.loadingState = true;
        safeSetState(() {});
        await Future.wait([
          Future(() async {
            await actions.getRegionsApiAction(
              (data) async {
                _model.regionsState = data;
                safeSetState(() {});
              },
              (message) async {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      message!,
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                            font: GoogleFonts.poppins(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).primaryText,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodySmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodySmall
                                .fontStyle,
                          ),
                    ),
                    duration: Duration(milliseconds: 4000),
                    backgroundColor: FlutterFlowTheme.of(context).secondary,
                  ),
                );
              },
              0,
            );
          }),
          Future(() async {
            await actions.getCategoriesApiAction(
              (data) async {
                _model.categoriesState = data;
                safeSetState(() {});
              },
              (message) async {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      message!,
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                            font: GoogleFonts.poppins(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).primaryText,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodySmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodySmall
                                .fontStyle,
                          ),
                    ),
                    duration: Duration(milliseconds: 4000),
                    backgroundColor: FlutterFlowTheme.of(context).secondary,
                  ),
                );
              },
              0,
            );
          }),
          Future(() async {
            await actions.getTypeCuisinesApiAction(
              (data) async {
                _model.typeCuisinesState = data;
                safeSetState(() {});
              },
              (message) async {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      message!,
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                            font: GoogleFonts.poppins(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).primaryText,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodySmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodySmall
                                .fontStyle,
                          ),
                    ),
                    duration: Duration(milliseconds: 4000),
                    backgroundColor: FlutterFlowTheme.of(context).secondary,
                  ),
                );
              },
              0,
            );
          }),
          Future(() async {
            await actions.getTypeChambresApiAction(
              (data) async {
                _model.typeChambresState = data;
                safeSetState(() {});
              },
              (message) async {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      message!,
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                            font: GoogleFonts.poppins(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).primaryText,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodySmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodySmall
                                .fontStyle,
                          ),
                    ),
                    duration: Duration(milliseconds: 4000),
                    backgroundColor: FlutterFlowTheme.of(context).secondary,
                  ),
                );
              },
              0,
            );
          }),
          Future(() async {
            await actions.getEtablissementByIdApiAction(
              (data) async {
                _model.establishmentState = data;
                safeSetState(() {});
                await Future.wait([
                  Future(() async {
                    safeSetState(() {
                      _model.nomTextFieldComponentModel.textController?.text =
                          _model.establishmentState!.nomEtablissement;
                    });
                  }),
                  Future(() async {
                    safeSetState(() {
                      _model.phoneTextFieldComponentModel.textController?.text =
                          _model.establishmentState!.telephoneEtablissement;
                    });
                  }),
                  Future(() async {
                    safeSetState(() {
                      _model.adresseTextFieldComponentModel.textController
                              ?.text =
                          _model.establishmentState!.adresseEtablissement;
                    });
                  }),
                  Future(() async {
                    safeSetState(() {
                      _model.emailTextFieldComponentModel.textController?.text =
                          _model.establishmentState!.emailEtablissement;
                    });
                  }),
                  Future(() async {
                    safeSetState(() {
                      _model.siteTextFieldComponentModel.textController?.text =
                          _model.establishmentState!.siteWebEtablissement;
                    });
                  }),
                  Future(() async {
                    safeSetState(() {
                      _model.nbrChambreNumericFieldComponentModel.textController
                              ?.text =
                          _model.establishmentState!.nombreChambre.toString();
                    });
                  }),
                  Future(() async {
                    safeSetState(() {
                      _model.latitudeNumericFieldComponentModel.textController
                              ?.text =
                          _model.establishmentState!.latitudeEtablissement
                              .toString();
                    });
                  }),
                  Future(() async {
                    safeSetState(() {
                      _model.longitudeNumericFieldComponentModel.textController
                              ?.text =
                          _model.establishmentState!.longitudeEtablissement
                              .toString();
                    });
                  }),
                  Future(() async {
                    safeSetState(() {
                      _model.ouvertureTextFieldComponentModel.textController
                              ?.text =
                          _model.establishmentState!.ouvertureEtablissement;
                    });
                  }),
                  Future(() async {
                    safeSetState(() {
                      _model.descriptionTextFieldComponentModel.textController
                              ?.text =
                          _model.establishmentState!.descriptionEtablissement;
                    });
                  }),
                  Future(() async {
                    safeSetState(() {
                      _model.nbrEtoileNumericFieldComponentModel.textController
                              ?.text =
                          _model.establishmentState!.nombreEtoile.toString();
                    });
                  }),
                  Future(() async {
                    safeSetState(() {
                      _model.parkingPriveBooleanFieldComponentModel
                              .switchValue =
                          _model.establishmentState!.parkingPrivee;
                    });
                  }),
                  Future(() async {
                    await actions.imageUrlToFFUploadedFileAction(
                      _model.establishmentState?.imageProfilEtablissement,
                      (file) async {
                        _model.photoProfileFile = file;
                        safeSetState(() {});
                      },
                    );
                  }),
                  Future(() async {
                    await actions.imagesUrlToFFUploadedFilesAction(
                      _model.establishmentState?.imagesGalerieEtablissement,
                      (files) async {
                        _model.galleryPhotos =
                            files.toList().cast<FFUploadedFile>();
                        safeSetState(() {});
                      },
                    );
                  }),
                  Future(() async {
                    _model.regionSelectedState =
                        _model.establishmentState?.region?.id;
                    _model.categorieSelectedState =
                        _model.establishmentState?.categorieEtablissement?.id;
                    _model.typeCuisineSelectedState = _model
                        .establishmentState!.typesCuisine
                        .map((e) => e.id)
                        .toList()
                        .toList()
                        .cast<int>();
                    _model.typeChambreSelectedState = _model
                        .establishmentState!.typeChambre
                        .map((e) => e.id)
                        .toList()
                        .toList()
                        .cast<int>();
                    _model.promotionSelectedState = _model
                        .establishmentState!.promotions
                        .map((e) => e.id)
                        .toList()
                        .toList()
                        .cast<int>();
                    safeSetState(() {});
                  }),
                  Future(() async {
                    safeSetState(() {
                      _model.prixMenuMinTextFieldTextController?.text =
                          data.prixMenu.montantMin.toString();
                    });
                    safeSetState(() {
                      _model.prixMenuMaxTextFieldTextController?.text =
                          data.prixMenu.montantMax.toString();
                    });
                  }),
                  Future(() async {
                    safeSetState(() {
                      _model.prixPlatMinTextFieldTextController?.text =
                          data.prixPlat.montantMin.toString();
                    });
                    safeSetState(() {
                      _model.prixPlatMaxTextFieldTextController?.text =
                          data.prixPlat.montantMax.toString();
                    });
                  }),
                ]);
              },
              (message) async {},
              widget!.id!,
            );
          }),
          Future(() async {
            await actions.getPromotionsApiAction(
              (data) async {
                _model.promotionsState = data;
                safeSetState(() {});
              },
              (message) async {},
              0,
            );
          }),
        ]);
        _model.loadingState = false;
        safeSetState(() {});
      } else {
        context.goNamed(
          SplashPageWidget.routeName,
          extra: <String, dynamic>{
            kTransitionInfoKey: TransitionInfo(
              hasTransition: true,
              transitionType: PageTransitionType.fade,
              duration: Duration(milliseconds: 0),
            ),
          },
        );
      }
    });

    _model.prixMenuMinTextFieldTextController ??= TextEditingController()
      ..addListener(() {
        debugLogWidgetClass(_model);
      });
    _model.prixMenuMinTextFieldFocusNode ??= FocusNode();

    _model.prixMenuMaxTextFieldTextController ??= TextEditingController()
      ..addListener(() {
        debugLogWidgetClass(_model);
      });
    _model.prixMenuMaxTextFieldFocusNode ??= FocusNode();

    _model.prixPlatMinTextFieldTextController ??= TextEditingController()
      ..addListener(() {
        debugLogWidgetClass(_model);
      });
    _model.prixPlatMinTextFieldFocusNode ??= FocusNode();

    _model.prixPlatMaxTextFieldTextController ??= TextEditingController()
      ..addListener(() {
        debugLogWidgetClass(_model);
      });
    _model.prixPlatMaxTextFieldFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);

    _model.dispose();

    super.dispose();
  }

  @override
  void didUpdateWidget(EstablishmentEditPageWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    _model.widget = widget;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = DebugModalRoute.of(context);
    if (route != null) {
      routeObserver.subscribe(this, route);
    }
    debugLogGlobalProperty(context);
  }

  @override
  void didPopNext() {
    if (mounted && DebugFlutterFlowModelContext.maybeOf(context) == null) {
      setState(() => _model.isRouteVisible = true);
      debugLogWidgetClass(_model);
    }
  }

  @override
  void didPush() {
    if (mounted && DebugFlutterFlowModelContext.maybeOf(context) == null) {
      setState(() => _model.isRouteVisible = true);
      debugLogWidgetClass(_model);
    }
  }

  @override
  void didPop() {
    _model.isRouteVisible = false;
  }

  @override
  void didPushNext() {
    _model.isRouteVisible = false;
  }

  @override
  Widget build(BuildContext context) {
    DebugFlutterFlowModelContext.maybeOf(context)
        ?.parentModelCallback
        ?.call(_model);
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        body: Row(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            wrapWithModel(
              model: _model.navBarModel,
              updateCallback: () => safeSetState(() {}),
              child: Builder(builder: (_) {
                return DebugFlutterFlowModelContext(
                  rootModel: _model.rootModel,
                  child: NavBarWidget(
                    selectedPageIndex: 1,
                  ),
                );
              }),
            ),
            Expanded(
              child: Align(
                alignment: AlignmentDirectional(0.0, -1.0),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      if (_model.loadingState == false)
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .primaryBackground,
                                ),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 16.0, 16.0, 0.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            wrapWithModel(
                                              model: _model.backButtonModel,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: Builder(builder: (_) {
                                                return DebugFlutterFlowModelContext(
                                                  rootModel: _model.rootModel,
                                                  child: BackButtonWidget(),
                                                );
                                              }),
                                            ),
                                            Expanded(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    valueOrDefault<String>(
                                                      _model.establishmentState
                                                          ?.nomEtablissement,
                                                      'Etablissement',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .headlineMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .poppins(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .headlineMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .headlineMedium
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .headlineMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .headlineMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    4.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Text(
                                                          'Etablissements / ',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FFAppState()
                                                                    .primaryColor,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    4.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Text(
                                                          'Modifier',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 10.0)),
                                        ),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          wrapWithModel(
                                            model: _model.nightModeButtonModel,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: Builder(builder: (_) {
                                              return DebugFlutterFlowModelContext(
                                                rootModel: _model.rootModel,
                                                child: NightModeButtonWidget(),
                                              );
                                            }),
                                          ),
                                          if (true == false)
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 12.0, 16.0, 12.0),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Container(
                                                    width: 50.0,
                                                    height: 50.0,
                                                    decoration: BoxDecoration(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .accent1,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12.0),
                                                      border: Border.all(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        width: 2.0,
                                                      ),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsets.all(2.0),
                                                      child: ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                        child: Image.asset(
                                                          'assets/images/FHORM_LOGO1_1.png',
                                                          width: 44.0,
                                                          height: 44.0,
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  if (responsiveVisibility(
                                                    context: context,
                                                    phone: false,
                                                  ))
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  12.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            'Fhorm Admin',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyLarge
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .poppins(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyLarge
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyLarge
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                          Text(
                                                            'fhorm@gmail.com',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .poppins(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .primaryBackground,
                                ),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      valueOrDefault<double>(
                                        FFAppConstants.pagePadding,
                                        0.0,
                                      ),
                                      10.0,
                                      valueOrDefault<double>(
                                        FFAppConstants.pagePadding,
                                        0.0,
                                      ),
                                      10.0),
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(),
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        wrapWithModel(
                                          model: _model.secondaryButtonModel,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: Builder(builder: (_) {
                                            return DebugFlutterFlowModelContext(
                                              rootModel: _model.rootModel,
                                              child: SecondaryButtonWidget(
                                                text: 'Annuler',
                                                onTap: () async {
                                                  await Future.wait([
                                                    Future(() async {
                                                      safeSetState(() {
                                                        _model
                                                                .nomTextFieldComponentModel
                                                                .textController
                                                                ?.text =
                                                            _model
                                                                .establishmentState!
                                                                .nomEtablissement;
                                                      });
                                                    }),
                                                    Future(() async {
                                                      safeSetState(() {
                                                        _model
                                                                .phoneTextFieldComponentModel
                                                                .textController
                                                                ?.text =
                                                            _model
                                                                .establishmentState!
                                                                .telephoneEtablissement;
                                                      });
                                                    }),
                                                    Future(() async {
                                                      safeSetState(() {
                                                        _model
                                                                .adresseTextFieldComponentModel
                                                                .textController
                                                                ?.text =
                                                            _model
                                                                .establishmentState!
                                                                .adresseEtablissement;
                                                      });
                                                    }),
                                                    Future(() async {
                                                      safeSetState(() {
                                                        _model
                                                                .emailTextFieldComponentModel
                                                                .textController
                                                                ?.text =
                                                            _model
                                                                .establishmentState!
                                                                .emailEtablissement;
                                                      });
                                                    }),
                                                    Future(() async {
                                                      safeSetState(() {
                                                        _model
                                                                .siteTextFieldComponentModel
                                                                .textController
                                                                ?.text =
                                                            _model
                                                                .establishmentState!
                                                                .siteWebEtablissement;
                                                      });
                                                    }),
                                                    Future(() async {
                                                      safeSetState(() {
                                                        _model
                                                                .nbrChambreNumericFieldComponentModel
                                                                .textController
                                                                ?.text =
                                                            _model
                                                                .establishmentState!
                                                                .nombreChambre
                                                                .toString();
                                                      });
                                                    }),
                                                    Future(() async {
                                                      safeSetState(() {
                                                        _model
                                                                .latitudeNumericFieldComponentModel
                                                                .textController
                                                                ?.text =
                                                            _model
                                                                .establishmentState!
                                                                .latitudeEtablissement
                                                                .toString();
                                                      });
                                                    }),
                                                    Future(() async {
                                                      safeSetState(() {
                                                        _model
                                                                .longitudeNumericFieldComponentModel
                                                                .textController
                                                                ?.text =
                                                            _model
                                                                .establishmentState!
                                                                .longitudeEtablissement
                                                                .toString();
                                                      });
                                                    }),
                                                    Future(() async {
                                                      safeSetState(() {
                                                        _model
                                                                .ouvertureTextFieldComponentModel
                                                                .textController
                                                                ?.text =
                                                            _model
                                                                .establishmentState!
                                                                .ouvertureEtablissement;
                                                      });
                                                    }),
                                                    Future(() async {
                                                      safeSetState(() {
                                                        _model
                                                                .descriptionTextFieldComponentModel
                                                                .textController
                                                                ?.text =
                                                            _model
                                                                .establishmentState!
                                                                .descriptionEtablissement;
                                                      });
                                                    }),
                                                    Future(() async {
                                                      safeSetState(() {
                                                        _model
                                                                .nbrEtoileNumericFieldComponentModel
                                                                .textController
                                                                ?.text =
                                                            _model
                                                                .establishmentState!
                                                                .nombreEtoile
                                                                .toString();
                                                      });
                                                    }),
                                                    Future(() async {
                                                      safeSetState(() {
                                                        _model.parkingPriveBooleanFieldComponentModel
                                                                .switchValue =
                                                            _model
                                                                .establishmentState!
                                                                .parkingPrivee;
                                                      });
                                                    }),
                                                    Future(() async {
                                                      await actions
                                                          .imageUrlToFFUploadedFileAction(
                                                        _model
                                                            .establishmentState
                                                            ?.imageProfilEtablissement,
                                                        (file) async {
                                                          _model.photoProfileFile =
                                                              file;
                                                          safeSetState(() {});
                                                        },
                                                      );
                                                    }),
                                                    Future(() async {
                                                      await actions
                                                          .imagesUrlToFFUploadedFilesAction(
                                                        _model
                                                            .establishmentState
                                                            ?.imagesGalerieEtablissement,
                                                        (files) async {
                                                          _model.galleryPhotos =
                                                              files.toList().cast<
                                                                  FFUploadedFile>();
                                                          safeSetState(() {});
                                                        },
                                                      );
                                                    }),
                                                    Future(() async {
                                                      _model.regionSelectedState =
                                                          _model
                                                              .establishmentState
                                                              ?.region
                                                              ?.id;
                                                      _model.categorieSelectedState =
                                                          _model
                                                              .establishmentState
                                                              ?.categorieEtablissement
                                                              ?.id;
                                                      _model.typeCuisineSelectedState =
                                                          _model
                                                              .establishmentState!
                                                              .typesCuisine
                                                              .map((e) => e.id)
                                                              .toList()
                                                              .cast<int>();
                                                      _model.typeChambreSelectedState =
                                                          _model
                                                              .establishmentState!
                                                              .typeChambre
                                                              .map((e) => e.id)
                                                              .toList()
                                                              .cast<int>();
                                                      _model.promotionSelectedState =
                                                          _model
                                                              .establishmentState!
                                                              .promotions
                                                              .map((e) => e.id)
                                                              .toList()
                                                              .cast<int>();
                                                      safeSetState(() {});
                                                    }),
                                                    Future(() async {
                                                      safeSetState(() {
                                                        _model.prixMenuMinTextFieldTextController
                                                                ?.text =
                                                            _model
                                                                .establishmentState!
                                                                .prixMenu
                                                                .montantMin
                                                                .toString();
                                                      });
                                                      safeSetState(() {
                                                        _model.prixMenuMaxTextFieldTextController
                                                                ?.text =
                                                            _model
                                                                .establishmentState!
                                                                .prixMenu
                                                                .montantMax
                                                                .toString();
                                                      });
                                                    }),
                                                    Future(() async {
                                                      safeSetState(() {
                                                        _model.prixPlatMinTextFieldTextController
                                                                ?.text =
                                                            _model
                                                                .establishmentState!
                                                                .prixPlat
                                                                .montantMin
                                                                .toString();
                                                      });
                                                      safeSetState(() {
                                                        _model.prixPlatMaxTextFieldTextController
                                                                ?.text =
                                                            _model
                                                                .establishmentState!
                                                                .prixPlat
                                                                .montantMax
                                                                .toString();
                                                      });
                                                    }),
                                                  ]);
                                                },
                                              ),
                                            );
                                          }),
                                        ),
                                        wrapWithModel(
                                          model: _model.primaryButtonModel,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: Builder(builder: (_) {
                                            return DebugFlutterFlowModelContext(
                                              rootModel: _model.rootModel,
                                              child: PrimaryButtonWidget(
                                                text: 'Enregistrer',
                                                onTap: () async {
                                                  _model.isValidate = true;
                                                  if (_model.formKey
                                                              .currentState ==
                                                          null ||
                                                      !_model
                                                          .formKey.currentState!
                                                          .validate()) {
                                                    _model.isValidate = false;
                                                  }
                                                  if (_model.isValidate ==
                                                      true) {
                                                    if ((_model.regionSelectedState != null) &&
                                                        (_model.categorieSelectedState !=
                                                            null) &&
                                                        (_model.photoProfileFile !=
                                                                null &&
                                                            (_model
                                                                    .photoProfileFile
                                                                    ?.bytes
                                                                    ?.isNotEmpty ??
                                                                false))) {
                                                      await actions
                                                          .updateEtablissementApiAction(
                                                        EtablissementStruct(
                                                          idEtablissement:
                                                              widget!.id,
                                                          nomEtablissement: _model
                                                              .nomTextFieldComponentModel
                                                              .textController
                                                              .text,
                                                          adresseEtablissement:
                                                              _model
                                                                  .adresseTextFieldComponentModel
                                                                  .textController
                                                                  .text,
                                                          telephoneEtablissement:
                                                              _model
                                                                  .phoneTextFieldComponentModel
                                                                  .textController
                                                                  .text,
                                                          emailEtablissement: _model
                                                              .emailTextFieldComponentModel
                                                              .textController
                                                              .text,
                                                          siteWebEtablissement:
                                                              _model
                                                                  .siteTextFieldComponentModel
                                                                  .textController
                                                                  .text,
                                                          descriptionEtablissement:
                                                              _model
                                                                  .descriptionTextFieldComponentModel
                                                                  .textController
                                                                  .text,
                                                          ouvertureEtablissement:
                                                              _model
                                                                  .ouvertureTextFieldComponentModel
                                                                  .textController
                                                                  .text,
                                                          latitudeEtablissement:
                                                              functions.toDoubleFunction(_model
                                                                  .latitudeNumericFieldComponentModel
                                                                  .textController
                                                                  .text),
                                                          longitudeEtablissement:
                                                              functions.toDoubleFunction(_model
                                                                  .longitudeNumericFieldComponentModel
                                                                  .textController
                                                                  .text),
                                                          parkingPrivee: _model
                                                              .parkingPriveBooleanFieldComponentModel
                                                              .switchValue,
                                                          nombreChambre: functions
                                                              .toIntFunction(_model
                                                                  .nbrChambreNumericFieldComponentModel
                                                                  .textController
                                                                  .text),
                                                          nombreEtoile: functions
                                                              .toIntFunction(_model
                                                                  .nbrEtoileNumericFieldComponentModel
                                                                  .textController
                                                                  .text),
                                                          categorieEtablissement:
                                                              functions
                                                                  .toCategorieFunction(
                                                                      _model
                                                                          .categorieSelectedState),
                                                          region: functions
                                                              .toRegionFunction(
                                                                  _model
                                                                      .regionSelectedState),
                                                          typesCuisine: functions
                                                              .toListCuisineFunction(
                                                                  _model
                                                                      .typeCuisineSelectedState
                                                                      .toList()),
                                                          typeChambre: functions
                                                              .toListTypeChambreFunction(
                                                                  _model
                                                                      .typeChambreSelectedState
                                                                      .toList()),
                                                          prixMenu:
                                                              PrixMenuStruct(
                                                            id: _model
                                                                .establishmentState
                                                                ?.prixMenu
                                                                ?.id,
                                                            idPrixMenu: _model
                                                                .establishmentState
                                                                ?.prixMenu
                                                                ?.id,
                                                            montantMin: functions
                                                                .toDoubleFunction(
                                                                    _model
                                                                        .prixMenuMinTextFieldTextController
                                                                        .text),
                                                            montantMax: functions
                                                                .toDoubleFunction(
                                                                    _model
                                                                        .prixMenuMaxTextFieldTextController
                                                                        .text),
                                                          ),
                                                          prixPlat:
                                                              PrixPlatStruct(
                                                            id: _model
                                                                .establishmentState
                                                                ?.prixPlat
                                                                ?.id,
                                                            idPrixPlat: _model
                                                                .establishmentState
                                                                ?.prixPlat
                                                                ?.id,
                                                            montantMin: functions
                                                                .toDoubleFunction(
                                                                    _model
                                                                        .prixPlatMinTextFieldTextController
                                                                        .text),
                                                            montantMax: functions
                                                                .toDoubleFunction(
                                                                    _model
                                                                        .prixPlatMaxTextFieldTextController
                                                                        .text),
                                                          ),
                                                          promotions: functions
                                                              .toListPromotionFunction(
                                                                  _model
                                                                      .promotionSelectedState
                                                                      .toList()),
                                                        ),
                                                        _model.photoProfileFile,
                                                        _model.galleryPhotos
                                                            .toList(),
                                                        () async {
                                                          context.safePop();
                                                          ScaffoldMessenger.of(
                                                                  context)
                                                              .showSnackBar(
                                                            SnackBar(
                                                              content: Text(
                                                                'Modification d\'un établissement réussi',
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .poppins(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodySmall
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodySmall
                                                                            .fontStyle,
                                                                      ),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .info,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontStyle,
                                                                    ),
                                                              ),
                                                              duration: Duration(
                                                                  milliseconds:
                                                                      4000),
                                                              backgroundColor:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .success,
                                                            ),
                                                          );
                                                        },
                                                        (message) async {
                                                          ScaffoldMessenger.of(
                                                                  context)
                                                              .showSnackBar(
                                                            SnackBar(
                                                              content: Text(
                                                                message!,
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .poppins(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodySmall
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodySmall
                                                                            .fontStyle,
                                                                      ),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .info,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontStyle,
                                                                    ),
                                                              ),
                                                              duration: Duration(
                                                                  milliseconds:
                                                                      4000),
                                                              backgroundColor:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .error,
                                                            ),
                                                          );
                                                        },
                                                        _model
                                                            .typeCuisinesState,
                                                        _model
                                                            .typeChambresState,
                                                        _model.promotionsState,
                                                        widget!.id!,
                                                      );
                                                    } else {
                                                      ScaffoldMessenger.of(
                                                              context)
                                                          .showSnackBar(
                                                        SnackBar(
                                                          content: Text(
                                                            'Veuillez remplir tous les champs obligatoires',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodySmall
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .poppins(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .info,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                          duration: Duration(
                                                              milliseconds:
                                                                  4000),
                                                          backgroundColor:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .error,
                                                        ),
                                                      );
                                                    }
                                                  }

                                                  safeSetState(() {});
                                                },
                                              ),
                                            );
                                          }),
                                        ),
                                      ].divide(SizedBox(width: 10.0)),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      valueOrDefault<double>(
                                        FFAppConstants.pagePadding,
                                        0.0,
                                      ),
                                      0.0,
                                      valueOrDefault<double>(
                                        FFAppConstants.pagePadding,
                                        0.0,
                                      ),
                                      0.0),
                                  child: SingleChildScrollView(
                                    primary: false,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              flex: 2,
                                              child: Card(
                                                clipBehavior:
                                                    Clip.antiAliasWithSaveLayer,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                elevation: 2.0,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.all(20.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Form(
                                                        key: _model.formKey,
                                                        autovalidateMode:
                                                            AutovalidateMode
                                                                .disabled,
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Expanded(
                                                                  child: Text(
                                                                    'Informations générales',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.poppins(
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                          ),
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              children: [
                                                                Expanded(
                                                                  child:
                                                                      Container(
                                                                    width: double
                                                                        .infinity,
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child:
                                                                        wrapWithModel(
                                                                      model: _model
                                                                          .nomTextFieldComponentModel,
                                                                      updateCallback:
                                                                          () =>
                                                                              safeSetState(() {}),
                                                                      updateOnChange:
                                                                          true,
                                                                      child: Builder(
                                                                          builder:
                                                                              (_) {
                                                                        return DebugFlutterFlowModelContext(
                                                                          rootModel:
                                                                              _model.rootModel,
                                                                          child:
                                                                              TextFieldComponentWidget(
                                                                            label:
                                                                                'Nom',
                                                                            hintText:
                                                                                'Nom',
                                                                            isRequired:
                                                                                true,
                                                                          ),
                                                                        );
                                                                      }),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Expanded(
                                                                  child:
                                                                      Container(
                                                                    width: double
                                                                        .infinity,
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child:
                                                                        wrapWithModel(
                                                                      model: _model
                                                                          .phoneTextFieldComponentModel,
                                                                      updateCallback:
                                                                          () =>
                                                                              safeSetState(() {}),
                                                                      updateOnChange:
                                                                          true,
                                                                      child: Builder(
                                                                          builder:
                                                                              (_) {
                                                                        return DebugFlutterFlowModelContext(
                                                                          rootModel:
                                                                              _model.rootModel,
                                                                          child:
                                                                              TextFieldComponentWidget(
                                                                            label:
                                                                                'Phone',
                                                                            hintText:
                                                                                'Phone',
                                                                            isRequired:
                                                                                true,
                                                                          ),
                                                                        );
                                                                      }),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  width: 20.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              children: [
                                                                Expanded(
                                                                  child:
                                                                      Container(
                                                                    width: double
                                                                        .infinity,
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child:
                                                                        wrapWithModel(
                                                                      model: _model
                                                                          .adresseTextFieldComponentModel,
                                                                      updateCallback:
                                                                          () =>
                                                                              safeSetState(() {}),
                                                                      updateOnChange:
                                                                          true,
                                                                      child: Builder(
                                                                          builder:
                                                                              (_) {
                                                                        return DebugFlutterFlowModelContext(
                                                                          rootModel:
                                                                              _model.rootModel,
                                                                          child:
                                                                              TextFieldComponentWidget(
                                                                            label:
                                                                                'Adresse',
                                                                            hintText:
                                                                                'Adresse',
                                                                            isRequired:
                                                                                true,
                                                                          ),
                                                                        );
                                                                      }),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Expanded(
                                                                  child:
                                                                      Container(
                                                                    width: double
                                                                        .infinity,
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child:
                                                                        wrapWithModel(
                                                                      model: _model
                                                                          .emailTextFieldComponentModel,
                                                                      updateCallback:
                                                                          () =>
                                                                              safeSetState(() {}),
                                                                      updateOnChange:
                                                                          true,
                                                                      child: Builder(
                                                                          builder:
                                                                              (_) {
                                                                        return DebugFlutterFlowModelContext(
                                                                          rootModel:
                                                                              _model.rootModel,
                                                                          child:
                                                                              TextFieldComponentWidget(
                                                                            label:
                                                                                'Email',
                                                                            hintText:
                                                                                'Email',
                                                                            isRequired:
                                                                                false,
                                                                          ),
                                                                        );
                                                                      }),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  width: 20.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              children: [
                                                                Expanded(
                                                                  child:
                                                                      Container(
                                                                    width: double
                                                                        .infinity,
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child:
                                                                        wrapWithModel(
                                                                      model: _model
                                                                          .siteTextFieldComponentModel,
                                                                      updateCallback:
                                                                          () =>
                                                                              safeSetState(() {}),
                                                                      updateOnChange:
                                                                          true,
                                                                      child: Builder(
                                                                          builder:
                                                                              (_) {
                                                                        return DebugFlutterFlowModelContext(
                                                                          rootModel:
                                                                              _model.rootModel,
                                                                          child:
                                                                              TextFieldComponentWidget(
                                                                            label:
                                                                                'Site web',
                                                                            hintText:
                                                                                'Site web',
                                                                            isRequired:
                                                                                false,
                                                                          ),
                                                                        );
                                                                      }),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Expanded(
                                                                  child:
                                                                      Container(
                                                                    width: double
                                                                        .infinity,
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child:
                                                                        wrapWithModel(
                                                                      model: _model
                                                                          .nbrChambreNumericFieldComponentModel,
                                                                      updateCallback:
                                                                          () =>
                                                                              safeSetState(() {}),
                                                                      updateOnChange:
                                                                          true,
                                                                      child: Builder(
                                                                          builder:
                                                                              (_) {
                                                                        return DebugFlutterFlowModelContext(
                                                                          rootModel:
                                                                              _model.rootModel,
                                                                          child:
                                                                              NumericFieldComponentWidget(
                                                                            label:
                                                                                'Nombre chambre',
                                                                            hintText:
                                                                                'Nombre chambre',
                                                                            isRequired:
                                                                                false,
                                                                          ),
                                                                        );
                                                                      }),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  width: 20.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              children: [
                                                                Expanded(
                                                                  child:
                                                                      Container(
                                                                    width: double
                                                                        .infinity,
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child:
                                                                        wrapWithModel(
                                                                      model: _model
                                                                          .latitudeNumericFieldComponentModel,
                                                                      updateCallback:
                                                                          () =>
                                                                              safeSetState(() {}),
                                                                      updateOnChange:
                                                                          true,
                                                                      child: Builder(
                                                                          builder:
                                                                              (_) {
                                                                        return DebugFlutterFlowModelContext(
                                                                          rootModel:
                                                                              _model.rootModel,
                                                                          child:
                                                                              NumericFieldComponentWidget(
                                                                            label:
                                                                                'Latitude',
                                                                            hintText:
                                                                                'Latitude',
                                                                            isRequired:
                                                                                false,
                                                                          ),
                                                                        );
                                                                      }),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Expanded(
                                                                  child:
                                                                      Container(
                                                                    width: double
                                                                        .infinity,
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child:
                                                                        wrapWithModel(
                                                                      model: _model
                                                                          .longitudeNumericFieldComponentModel,
                                                                      updateCallback:
                                                                          () =>
                                                                              safeSetState(() {}),
                                                                      updateOnChange:
                                                                          true,
                                                                      child: Builder(
                                                                          builder:
                                                                              (_) {
                                                                        return DebugFlutterFlowModelContext(
                                                                          rootModel:
                                                                              _model.rootModel,
                                                                          child:
                                                                              NumericFieldComponentWidget(
                                                                            label:
                                                                                'Longitude',
                                                                            hintText:
                                                                                'Longitude',
                                                                            isRequired:
                                                                                false,
                                                                          ),
                                                                        );
                                                                      }),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  width: 20.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Expanded(
                                                                  child:
                                                                      Container(
                                                                    width: double
                                                                        .infinity,
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child:
                                                                        wrapWithModel(
                                                                      model: _model
                                                                          .ouvertureTextFieldComponentModel,
                                                                      updateCallback:
                                                                          () =>
                                                                              safeSetState(() {}),
                                                                      updateOnChange:
                                                                          true,
                                                                      child: Builder(
                                                                          builder:
                                                                              (_) {
                                                                        return DebugFlutterFlowModelContext(
                                                                          rootModel:
                                                                              _model.rootModel,
                                                                          child:
                                                                              TextFieldComponentWidget(
                                                                            label:
                                                                                'Ouverture',
                                                                            hintText:
                                                                                'Ouverture',
                                                                            isRequired:
                                                                                true,
                                                                            maxLines:
                                                                                5,
                                                                          ),
                                                                        );
                                                                      }),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Expanded(
                                                                  child:
                                                                      Container(
                                                                    width: double
                                                                        .infinity,
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child:
                                                                        wrapWithModel(
                                                                      model: _model
                                                                          .descriptionTextFieldComponentModel,
                                                                      updateCallback:
                                                                          () =>
                                                                              safeSetState(() {}),
                                                                      updateOnChange:
                                                                          true,
                                                                      child: Builder(
                                                                          builder:
                                                                              (_) {
                                                                        return DebugFlutterFlowModelContext(
                                                                          rootModel:
                                                                              _model.rootModel,
                                                                          child:
                                                                              TextFieldComponentWidget(
                                                                            label:
                                                                                'Description',
                                                                            hintText:
                                                                                'Description',
                                                                            isRequired:
                                                                                true,
                                                                            maxLines:
                                                                                5,
                                                                          ),
                                                                        );
                                                                      }),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  width: 20.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Expanded(
                                                                  child:
                                                                      Container(
                                                                    width: double
                                                                        .infinity,
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child:
                                                                        wrapWithModel(
                                                                      model: _model
                                                                          .nbrEtoileNumericFieldComponentModel,
                                                                      updateCallback:
                                                                          () =>
                                                                              safeSetState(() {}),
                                                                      updateOnChange:
                                                                          true,
                                                                      child: Builder(
                                                                          builder:
                                                                              (_) {
                                                                        return DebugFlutterFlowModelContext(
                                                                          rootModel:
                                                                              _model.rootModel,
                                                                          child:
                                                                              NumericFieldComponentWidget(
                                                                            label:
                                                                                'Nombre d\'étoile',
                                                                            hintText:
                                                                                'Nombre d\'étoile',
                                                                            isRequired:
                                                                                false,
                                                                          ),
                                                                        );
                                                                      }),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Expanded(
                                                                  child:
                                                                      Container(
                                                                    width: double
                                                                        .infinity,
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child:
                                                                        wrapWithModel(
                                                                      model: _model
                                                                          .parkingPriveBooleanFieldComponentModel,
                                                                      updateCallback:
                                                                          () =>
                                                                              safeSetState(() {}),
                                                                      updateOnChange:
                                                                          true,
                                                                      child: Builder(
                                                                          builder:
                                                                              (_) {
                                                                        return DebugFlutterFlowModelContext(
                                                                          rootModel:
                                                                              _model.rootModel,
                                                                          child:
                                                                              BooleanFieldComponentWidget(
                                                                            label:
                                                                                'Parking privé',
                                                                            hintText:
                                                                                'Parking privé',
                                                                            isRequired:
                                                                                false,
                                                                          ),
                                                                        );
                                                                      }),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  width: 20.0)),
                                                            ),
                                                          ].divide(SizedBox(
                                                              height: 20.0)),
                                                        ),
                                                      ),
                                                      Column(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    -1.0, 0.0),
                                                            child: Text(
                                                              'Photos',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .titleSmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .poppins(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .fontStyle,
                                                                    ),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                          Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            -1.0,
                                                                            0.0),
                                                                    child: Text(
                                                                      'Photo de profil',
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.poppins(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                  Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            -1.0,
                                                                            0.0),
                                                                    child: Text(
                                                                      '*',
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.poppins(
                                                                              fontWeight: FontWeight.bold,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).error,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              Container(
                                                                width: double
                                                                    .infinity,
                                                                height: 200.0,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                ),
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        0.0,
                                                                        0.0),
                                                                child: Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    if (_model.photoProfileFile ==
                                                                            null ||
                                                                        (_model.photoProfileFile?.bytes?.isEmpty ??
                                                                            true))
                                                                      InkWell(
                                                                        splashColor:
                                                                            Colors.transparent,
                                                                        focusColor:
                                                                            Colors.transparent,
                                                                        hoverColor:
                                                                            Colors.transparent,
                                                                        highlightColor:
                                                                            Colors.transparent,
                                                                        onTap:
                                                                            () async {
                                                                          final selectedMedia =
                                                                              await selectMedia(
                                                                            mediaSource:
                                                                                MediaSource.photoGallery,
                                                                            multiImage:
                                                                                false,
                                                                          );
                                                                          if (selectedMedia != null &&
                                                                              selectedMedia.every((m) => validateFileFormat(m.storagePath, context))) {
                                                                            safeSetState(() =>
                                                                                _model.isDataUploading1 = true);
                                                                            var selectedUploadedFiles =
                                                                                <FFUploadedFile>[];

                                                                            try {
                                                                              selectedUploadedFiles = selectedMedia
                                                                                  .map((m) => FFUploadedFile(
                                                                                        name: m.storagePath.split('/').last,
                                                                                        bytes: m.bytes,
                                                                                        height: m.dimensions?.height,
                                                                                        width: m.dimensions?.width,
                                                                                        blurHash: m.blurHash,
                                                                                      ))
                                                                                  .toList();
                                                                            } finally {
                                                                              _model.isDataUploading1 = false;
                                                                            }
                                                                            if (selectedUploadedFiles.length ==
                                                                                selectedMedia.length) {
                                                                              safeSetState(() {
                                                                                _model.uploadedLocalFile1 = selectedUploadedFiles.first;
                                                                              });
                                                                            } else {
                                                                              safeSetState(() {});
                                                                              return;
                                                                            }
                                                                          }

                                                                          _model.photoProfileFile =
                                                                              _model.uploadedLocalFile1;
                                                                          safeSetState(
                                                                              () {});
                                                                        },
                                                                        child:
                                                                            Container(
                                                                          width:
                                                                              100.0,
                                                                          height:
                                                                              100.0,
                                                                          decoration:
                                                                              BoxDecoration(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).primaryBackground,
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          child:
                                                                              Visibility(
                                                                            visible:
                                                                                _model.photoProfileFile == null || (_model.photoProfileFile?.bytes?.isEmpty ?? true),
                                                                            child:
                                                                                Column(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              children: [
                                                                                Icon(
                                                                                  Icons.add_photo_alternate_outlined,
                                                                                  color: FlutterFlowTheme.of(context).primaryText,
                                                                                  size: 24.0,
                                                                                ),
                                                                                Text(
                                                                                  'Cliquez pour ajouter une image',
                                                                                  textAlign: TextAlign.center,
                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                        font: GoogleFonts.poppins(
                                                                                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    if (_model.photoProfileFile !=
                                                                            null &&
                                                                        (_model.photoProfileFile?.bytes?.isNotEmpty ??
                                                                            false))
                                                                      Container(
                                                                        width:
                                                                            120.0,
                                                                        height:
                                                                            120.0,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                        child:
                                                                            Stack(
                                                                          alignment: AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                          children: [
                                                                            Container(
                                                                              decoration: BoxDecoration(
                                                                                color: FlutterFlowTheme.of(context).primaryBackground,
                                                                                borderRadius: BorderRadius.circular(8.0),
                                                                              ),
                                                                              child: ClipRRect(
                                                                                borderRadius: BorderRadius.circular(8.0),
                                                                                child: Image.memory(
                                                                                  _model.photoProfileFile?.bytes ?? Uint8List.fromList([]),
                                                                                  width: 100.0,
                                                                                  height: 100.0,
                                                                                  fit: BoxFit.cover,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Align(
                                                                              alignment: AlignmentDirectional(1.0, -1.0),
                                                                              child: FlutterFlowIconButton(
                                                                                borderRadius: 60.0,
                                                                                buttonSize: 35.0,
                                                                                fillColor: valueOrDefault<Color>(
                                                                                  FFAppState().primaryColor,
                                                                                  FlutterFlowTheme.of(context).primary,
                                                                                ),
                                                                                icon: Icon(
                                                                                  Icons.edit_sharp,
                                                                                  color: FlutterFlowTheme.of(context).info,
                                                                                  size: 20.0,
                                                                                ),
                                                                                onPressed: () async {
                                                                                  final selectedMedia = await selectMedia(
                                                                                    mediaSource: MediaSource.photoGallery,
                                                                                    multiImage: false,
                                                                                  );
                                                                                  if (selectedMedia != null && selectedMedia.every((m) => validateFileFormat(m.storagePath, context))) {
                                                                                    safeSetState(() => _model.isDataUploading2 = true);
                                                                                    var selectedUploadedFiles = <FFUploadedFile>[];

                                                                                    try {
                                                                                      selectedUploadedFiles = selectedMedia
                                                                                          .map((m) => FFUploadedFile(
                                                                                                name: m.storagePath.split('/').last,
                                                                                                bytes: m.bytes,
                                                                                                height: m.dimensions?.height,
                                                                                                width: m.dimensions?.width,
                                                                                                blurHash: m.blurHash,
                                                                                              ))
                                                                                          .toList();
                                                                                    } finally {
                                                                                      _model.isDataUploading2 = false;
                                                                                    }
                                                                                    if (selectedUploadedFiles.length == selectedMedia.length) {
                                                                                      safeSetState(() {
                                                                                        _model.uploadedLocalFile2 = selectedUploadedFiles.first;
                                                                                      });
                                                                                    } else {
                                                                                      safeSetState(() {});
                                                                                      return;
                                                                                    }
                                                                                  }

                                                                                  _model.photoProfileFile = _model.uploadedLocalFile2;
                                                                                  safeSetState(() {});
                                                                                },
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                height: 5.0)),
                                                          ),
                                                          Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        -1.0,
                                                                        0.0),
                                                                child: Text(
                                                                  'Gallerie photo',
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .poppins(
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width: double
                                                                    .infinity,
                                                                height: 200.0,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                ),
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        0.0,
                                                                        0.0),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    Builder(
                                                                      builder:
                                                                          (context) {
                                                                        final galleryPhoto = _model
                                                                            .galleryPhotos
                                                                            .toList();
                                                                        _model.debugGeneratorVariables['galleryPhoto${galleryPhoto.length > 100 ? ' (first 100)' : ''}'] =
                                                                            debugSerializeParam(
                                                                          galleryPhoto
                                                                              .take(100),
                                                                          ParamType
                                                                              .FFUploadedFile,
                                                                          isList:
                                                                              true,
                                                                          link:
                                                                              'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
                                                                          name:
                                                                              'FFUploadedFile',
                                                                          nullable:
                                                                              false,
                                                                        );
                                                                        debugLogWidgetClass(
                                                                            _model);

                                                                        return Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.min,
                                                                          children: List.generate(
                                                                              galleryPhoto.length,
                                                                              (galleryPhotoIndex) {
                                                                            final galleryPhotoItem =
                                                                                galleryPhoto[galleryPhotoIndex];
                                                                            return Padding(
                                                                              padding: EdgeInsets.all(10.0),
                                                                              child: Container(
                                                                                width: 100.0,
                                                                                height: 100.0,
                                                                                decoration: BoxDecoration(
                                                                                  color: FlutterFlowTheme.of(context).primaryBackground,
                                                                                  borderRadius: BorderRadius.circular(8.0),
                                                                                ),
                                                                                child: Stack(
                                                                                  children: [
                                                                                    ClipRRect(
                                                                                      borderRadius: BorderRadius.circular(8.0),
                                                                                      child: Image.memory(
                                                                                        galleryPhotoItem.bytes ?? Uint8List.fromList([]),
                                                                                        width: 200.0,
                                                                                        height: 200.0,
                                                                                        fit: BoxFit.cover,
                                                                                      ),
                                                                                    ),
                                                                                    Align(
                                                                                      alignment: AlignmentDirectional(1.0, -1.0),
                                                                                      child: FlutterFlowIconButton(
                                                                                        borderRadius: 8.0,
                                                                                        buttonSize: 40.0,
                                                                                        fillColor: FlutterFlowTheme.of(context).error,
                                                                                        icon: Icon(
                                                                                          Icons.delete_outline,
                                                                                          color: FlutterFlowTheme.of(context).info,
                                                                                          size: 24.0,
                                                                                        ),
                                                                                        onPressed: () async {
                                                                                          _model.removeFromGalleryPhotos(galleryPhotoItem);
                                                                                          safeSetState(() {});
                                                                                        },
                                                                                      ),
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                              ),
                                                                            );
                                                                          }),
                                                                        );
                                                                      },
                                                                    ),
                                                                    Padding(
                                                                      padding:
                                                                          EdgeInsets.all(
                                                                              10.0),
                                                                      child:
                                                                          InkWell(
                                                                        splashColor:
                                                                            Colors.transparent,
                                                                        focusColor:
                                                                            Colors.transparent,
                                                                        hoverColor:
                                                                            Colors.transparent,
                                                                        highlightColor:
                                                                            Colors.transparent,
                                                                        onTap:
                                                                            () async {
                                                                          final selectedMedia =
                                                                              await selectMedia(
                                                                            mediaSource:
                                                                                MediaSource.photoGallery,
                                                                            multiImage:
                                                                                false,
                                                                          );
                                                                          if (selectedMedia != null &&
                                                                              selectedMedia.every((m) => validateFileFormat(m.storagePath, context))) {
                                                                            safeSetState(() =>
                                                                                _model.isDataUploading3 = true);
                                                                            var selectedUploadedFiles =
                                                                                <FFUploadedFile>[];

                                                                            try {
                                                                              selectedUploadedFiles = selectedMedia
                                                                                  .map((m) => FFUploadedFile(
                                                                                        name: m.storagePath.split('/').last,
                                                                                        bytes: m.bytes,
                                                                                        height: m.dimensions?.height,
                                                                                        width: m.dimensions?.width,
                                                                                        blurHash: m.blurHash,
                                                                                      ))
                                                                                  .toList();
                                                                            } finally {
                                                                              _model.isDataUploading3 = false;
                                                                            }
                                                                            if (selectedUploadedFiles.length ==
                                                                                selectedMedia.length) {
                                                                              safeSetState(() {
                                                                                _model.uploadedLocalFile3 = selectedUploadedFiles.first;
                                                                              });
                                                                            } else {
                                                                              safeSetState(() {});
                                                                              return;
                                                                            }
                                                                          }

                                                                          _model
                                                                              .addToGalleryPhotos(_model.uploadedLocalFile3);
                                                                          safeSetState(
                                                                              () {});
                                                                        },
                                                                        child:
                                                                            Container(
                                                                          width:
                                                                              100.0,
                                                                          height:
                                                                              100.0,
                                                                          decoration:
                                                                              BoxDecoration(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).primaryBackground,
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          child:
                                                                              Column(
                                                                            mainAxisSize:
                                                                                MainAxisSize.max,
                                                                            mainAxisAlignment:
                                                                                MainAxisAlignment.center,
                                                                            children: [
                                                                              Icon(
                                                                                Icons.add_photo_alternate_outlined,
                                                                                color: FlutterFlowTheme.of(context).primaryText,
                                                                                size: 24.0,
                                                                              ),
                                                                              Text(
                                                                                'Cliquez pour ajouter une image',
                                                                                textAlign: TextAlign.center,
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      font: GoogleFonts.poppins(
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                height: 5.0)),
                                                          ),
                                                        ].divide(SizedBox(
                                                            height: 10.0)),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 20.0)),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Card(
                                                clipBehavior:
                                                    Clip.antiAliasWithSaveLayer,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                elevation: 2.0,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.all(20.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Expanded(
                                                            child: Text(
                                                              'Autres',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .titleSmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .poppins(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .fontStyle,
                                                                    ),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      if (_model.regionsState !=
                                                          null)
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              wrapWithModel(
                                                                model: _model
                                                                    .labelFormModel1,
                                                                updateCallback: () =>
                                                                    safeSetState(
                                                                        () {}),
                                                                child: Builder(
                                                                    builder:
                                                                        (_) {
                                                                  return DebugFlutterFlowModelContext(
                                                                    rootModel:
                                                                        _model
                                                                            .rootModel,
                                                                    child:
                                                                        LabelFormWidget(
                                                                      label:
                                                                          'Région',
                                                                      isRequired:
                                                                          true,
                                                                    ),
                                                                  );
                                                                }),
                                                              ),
                                                              Container(
                                                                width: double
                                                                    .infinity,
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child:
                                                                    Container(
                                                                  width: double
                                                                      .infinity,
                                                                  height: 40.0,
                                                                  child: custom_widgets
                                                                      .SingleDropdownWidget(
                                                                    width: double
                                                                        .infinity,
                                                                    height:
                                                                        40.0,
                                                                    hintText:
                                                                        'Sélectionner',
                                                                    searchHintText:
                                                                        'Rechercher',
                                                                    icon: Icon(
                                                                      Icons
                                                                          .keyboard_arrow_down,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                    ),
                                                                    maxHeight:
                                                                        300.0,
                                                                    fillColor: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryBackground,
                                                                    elevation:
                                                                        2.0,
                                                                    borderWidth:
                                                                        0.0,
                                                                    borderRadius:
                                                                        8.0,
                                                                    borderColor:
                                                                        Colors
                                                                            .transparent,
                                                                    hidesUnderline:
                                                                        true,
                                                                    disabled:
                                                                        false,
                                                                    isOverButton:
                                                                        false,
                                                                    isSearchable:
                                                                        true,
                                                                    selectedValue:
                                                                        _model
                                                                            .regionSelectedState,
                                                                    options: _model
                                                                        .regionsState!
                                                                        .content
                                                                        .map((e) => e
                                                                            .id)
                                                                        .toList()
                                                                        .sortedList(
                                                                            keyOf: (e) =>
                                                                                e,
                                                                            desc:
                                                                                false),
                                                                    optionLabels: _model
                                                                        .regionsState
                                                                        ?.content
                                                                        ?.map((e) => e
                                                                            .nomRegion)
                                                                        .toList()
                                                                        ?.sortedList(
                                                                            keyOf: (e) =>
                                                                                e,
                                                                            desc:
                                                                                false),
                                                                    onChanged:
                                                                        (value) async {
                                                                      _model.regionSelectedState =
                                                                          value;
                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                                  ),
                                                                ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                height: 5.0)),
                                                          ),
                                                        ),
                                                      if (_model
                                                              .categoriesState !=
                                                          null)
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              wrapWithModel(
                                                                model: _model
                                                                    .labelFormModel2,
                                                                updateCallback: () =>
                                                                    safeSetState(
                                                                        () {}),
                                                                child: Builder(
                                                                    builder:
                                                                        (_) {
                                                                  return DebugFlutterFlowModelContext(
                                                                    rootModel:
                                                                        _model
                                                                            .rootModel,
                                                                    child:
                                                                        LabelFormWidget(
                                                                      label:
                                                                          'Catégorie',
                                                                      isRequired:
                                                                          true,
                                                                    ),
                                                                  );
                                                                }),
                                                              ),
                                                              Container(
                                                                width: double
                                                                    .infinity,
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child:
                                                                    Container(
                                                                  width: double
                                                                      .infinity,
                                                                  height: 40.0,
                                                                  child: custom_widgets
                                                                      .SingleDropdownWidget(
                                                                    width: double
                                                                        .infinity,
                                                                    height:
                                                                        40.0,
                                                                    hintText:
                                                                        'Sélectionner',
                                                                    searchHintText:
                                                                        'Rechercher',
                                                                    icon: Icon(
                                                                      Icons
                                                                          .keyboard_arrow_down,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                    ),
                                                                    maxHeight:
                                                                        300.0,
                                                                    fillColor: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryBackground,
                                                                    elevation:
                                                                        2.0,
                                                                    borderWidth:
                                                                        0.0,
                                                                    borderRadius:
                                                                        8.0,
                                                                    borderColor:
                                                                        Colors
                                                                            .transparent,
                                                                    hidesUnderline:
                                                                        true,
                                                                    disabled:
                                                                        false,
                                                                    isOverButton:
                                                                        false,
                                                                    isSearchable:
                                                                        true,
                                                                    selectedValue:
                                                                        _model
                                                                            .categorieSelectedState,
                                                                    options: _model
                                                                        .categoriesState!
                                                                        .content
                                                                        .map((e) => e
                                                                            .id)
                                                                        .toList()
                                                                        .sortedList(
                                                                            keyOf: (e) =>
                                                                                e,
                                                                            desc:
                                                                                false),
                                                                    optionLabels: _model
                                                                        .categoriesState
                                                                        ?.content
                                                                        ?.map((e) => e
                                                                            .nomCategorie)
                                                                        .toList()
                                                                        ?.sortedList(
                                                                            keyOf: (e) =>
                                                                                e,
                                                                            desc:
                                                                                false),
                                                                    onChanged:
                                                                        (value) async {
                                                                      _model.categorieSelectedState =
                                                                          value;
                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                                  ),
                                                                ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                height: 5.0)),
                                                          ),
                                                        ),
                                                      if (_model
                                                              .typeCuisinesState !=
                                                          null)
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              wrapWithModel(
                                                                model: _model
                                                                    .labelFormModel3,
                                                                updateCallback: () =>
                                                                    safeSetState(
                                                                        () {}),
                                                                child: Builder(
                                                                    builder:
                                                                        (_) {
                                                                  return DebugFlutterFlowModelContext(
                                                                    rootModel:
                                                                        _model
                                                                            .rootModel,
                                                                    child:
                                                                        LabelFormWidget(
                                                                      label:
                                                                          'Type de cuisine',
                                                                      isRequired:
                                                                          false,
                                                                    ),
                                                                  );
                                                                }),
                                                              ),
                                                              Container(
                                                                width: double
                                                                    .infinity,
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child:
                                                                    Container(
                                                                  width: double
                                                                      .infinity,
                                                                  height: 40.0,
                                                                  child: custom_widgets
                                                                      .MultipleDropdownWidget(
                                                                    width: double
                                                                        .infinity,
                                                                    height:
                                                                        40.0,
                                                                    hintText:
                                                                        'Sélectionner',
                                                                    searchHintText:
                                                                        'Rechercher',
                                                                    icon: Icon(
                                                                      Icons
                                                                          .keyboard_arrow_down,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                    ),
                                                                    maxHeight:
                                                                        300.0,
                                                                    fillColor: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryBackground,
                                                                    elevation:
                                                                        2.0,
                                                                    borderWidth:
                                                                        0.0,
                                                                    borderRadius:
                                                                        8.0,
                                                                    borderColor:
                                                                        Colors
                                                                            .transparent,
                                                                    hidesUnderline:
                                                                        true,
                                                                    disabled:
                                                                        false,
                                                                    isOverButton:
                                                                        false,
                                                                    isSearchable:
                                                                        true,
                                                                    options: _model
                                                                        .typeCuisinesState!
                                                                        .content
                                                                        .map((e) => e
                                                                            .id)
                                                                        .toList()
                                                                        .sortedList(
                                                                            keyOf: (e) =>
                                                                                e,
                                                                            desc:
                                                                                false),
                                                                    optionLabels: _model
                                                                        .typeCuisinesState
                                                                        ?.content
                                                                        ?.map((e) => e
                                                                            .nomTypeCuisine)
                                                                        .toList()
                                                                        ?.sortedList(
                                                                            keyOf: (e) =>
                                                                                e,
                                                                            desc:
                                                                                false),
                                                                    selectedValue:
                                                                        _model
                                                                            .typeCuisineSelectedState,
                                                                    onChanged:
                                                                        (value) async {
                                                                      _model.typeCuisineSelectedState = value!
                                                                          .toList()
                                                                          .cast<
                                                                              int>();
                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                                  ),
                                                                ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                height: 5.0)),
                                                          ),
                                                        ),
                                                      if (_model
                                                              .typeChambresState !=
                                                          null)
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              wrapWithModel(
                                                                model: _model
                                                                    .labelFormModel4,
                                                                updateCallback: () =>
                                                                    safeSetState(
                                                                        () {}),
                                                                child: Builder(
                                                                    builder:
                                                                        (_) {
                                                                  return DebugFlutterFlowModelContext(
                                                                    rootModel:
                                                                        _model
                                                                            .rootModel,
                                                                    child:
                                                                        LabelFormWidget(
                                                                      label:
                                                                          'Type de chambre',
                                                                      isRequired:
                                                                          false,
                                                                    ),
                                                                  );
                                                                }),
                                                              ),
                                                              Container(
                                                                width: double
                                                                    .infinity,
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child:
                                                                    Container(
                                                                  width: double
                                                                      .infinity,
                                                                  height: 40.0,
                                                                  child: custom_widgets
                                                                      .MultipleDropdownWidget(
                                                                    width: double
                                                                        .infinity,
                                                                    height:
                                                                        40.0,
                                                                    hintText:
                                                                        'Sélectionner',
                                                                    searchHintText:
                                                                        'Rechercher',
                                                                    icon: Icon(
                                                                      Icons
                                                                          .keyboard_arrow_down,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                    ),
                                                                    maxHeight:
                                                                        300.0,
                                                                    fillColor: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryBackground,
                                                                    elevation:
                                                                        2.0,
                                                                    borderWidth:
                                                                        0.0,
                                                                    borderRadius:
                                                                        8.0,
                                                                    borderColor:
                                                                        Colors
                                                                            .transparent,
                                                                    hidesUnderline:
                                                                        true,
                                                                    disabled:
                                                                        false,
                                                                    isOverButton:
                                                                        false,
                                                                    isSearchable:
                                                                        true,
                                                                    options: _model
                                                                        .typeChambresState!
                                                                        .content
                                                                        .map((e) => e
                                                                            .id)
                                                                        .toList()
                                                                        .sortedList(
                                                                            keyOf: (e) =>
                                                                                e,
                                                                            desc:
                                                                                false),
                                                                    optionLabels: _model
                                                                        .typeChambresState
                                                                        ?.content
                                                                        ?.map((e) => e
                                                                            .nomTypeChambre)
                                                                        .toList()
                                                                        ?.sortedList(
                                                                            keyOf: (e) =>
                                                                                e,
                                                                            desc:
                                                                                false),
                                                                    selectedValue:
                                                                        _model
                                                                            .typeChambreSelectedState,
                                                                    onChanged:
                                                                        (value) async {
                                                                      _model.typeChambreSelectedState = value!
                                                                          .toList()
                                                                          .cast<
                                                                              int>();
                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                                  ),
                                                                ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                height: 5.0)),
                                                          ),
                                                        ),
                                                      Container(
                                                        height: 72.0,
                                                        decoration:
                                                            BoxDecoration(),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Expanded(
                                                              child:
                                                                  wrapWithModel(
                                                                model: _model
                                                                    .labelFormModel5,
                                                                updateCallback: () =>
                                                                    safeSetState(
                                                                        () {}),
                                                                child: Builder(
                                                                    builder:
                                                                        (_) {
                                                                  return DebugFlutterFlowModelContext(
                                                                    rootModel:
                                                                        _model
                                                                            .rootModel,
                                                                    child:
                                                                        LabelFormWidget(
                                                                      label:
                                                                          'Prix menu',
                                                                      isRequired:
                                                                          false,
                                                                    ),
                                                                  );
                                                                }),
                                                              ),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Expanded(
                                                                  child:
                                                                      Container(
                                                                    width: double
                                                                        .infinity,
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child:
                                                                        Container(
                                                                      width: double
                                                                          .infinity,
                                                                      child:
                                                                          TextFormField(
                                                                        controller:
                                                                            _model.prixMenuMinTextFieldTextController,
                                                                        focusNode:
                                                                            _model.prixMenuMinTextFieldFocusNode,
                                                                        autofocus:
                                                                            false,
                                                                        obscureText:
                                                                            false,
                                                                        decoration:
                                                                            InputDecoration(
                                                                          isDense:
                                                                              true,
                                                                          labelStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                font: GoogleFonts.poppins(
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                          hintText:
                                                                              'Min',
                                                                          hintStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                font: GoogleFonts.poppins(
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                          enabledBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: Color(0x00000000),
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          focusedBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: Color(0x00000000),
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          errorBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).error,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          focusedErrorBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).error,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          filled:
                                                                              true,
                                                                          fillColor:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.poppins(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                        maxLines:
                                                                            null,
                                                                        keyboardType: const TextInputType
                                                                            .numberWithOptions(
                                                                            decimal:
                                                                                true),
                                                                        cursorColor:
                                                                            FlutterFlowTheme.of(context).primaryText,
                                                                        validator: _model
                                                                            .prixMenuMinTextFieldTextControllerValidator
                                                                            .asValidator(context),
                                                                        inputFormatters: [
                                                                          FilteringTextInputFormatter.allow(
                                                                              RegExp('^[0-9\\-,.]+\$'))
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Expanded(
                                                                  child:
                                                                      Container(
                                                                    width: double
                                                                        .infinity,
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child:
                                                                        Container(
                                                                      width: double
                                                                          .infinity,
                                                                      child:
                                                                          TextFormField(
                                                                        controller:
                                                                            _model.prixMenuMaxTextFieldTextController,
                                                                        focusNode:
                                                                            _model.prixMenuMaxTextFieldFocusNode,
                                                                        autofocus:
                                                                            false,
                                                                        obscureText:
                                                                            false,
                                                                        decoration:
                                                                            InputDecoration(
                                                                          isDense:
                                                                              true,
                                                                          labelStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                font: GoogleFonts.poppins(
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                          hintText:
                                                                              'Max',
                                                                          hintStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                font: GoogleFonts.poppins(
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                          enabledBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: Color(0x00000000),
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          focusedBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: Color(0x00000000),
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          errorBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).error,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          focusedErrorBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).error,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          filled:
                                                                              true,
                                                                          fillColor:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.poppins(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                        maxLines:
                                                                            null,
                                                                        keyboardType: const TextInputType
                                                                            .numberWithOptions(
                                                                            decimal:
                                                                                true),
                                                                        cursorColor:
                                                                            FlutterFlowTheme.of(context).primaryText,
                                                                        validator: _model
                                                                            .prixMenuMaxTextFieldTextControllerValidator
                                                                            .asValidator(context),
                                                                        inputFormatters: [
                                                                          FilteringTextInputFormatter.allow(
                                                                              RegExp('^[0-9\\-,.]+\$'))
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  width: 10.0)),
                                                            ),
                                                          ].divide(SizedBox(
                                                              height: 5.0)),
                                                        ),
                                                      ),
                                                      Container(
                                                        height: 72.0,
                                                        decoration:
                                                            BoxDecoration(),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Expanded(
                                                              child:
                                                                  wrapWithModel(
                                                                model: _model
                                                                    .labelFormModel6,
                                                                updateCallback: () =>
                                                                    safeSetState(
                                                                        () {}),
                                                                child: Builder(
                                                                    builder:
                                                                        (_) {
                                                                  return DebugFlutterFlowModelContext(
                                                                    rootModel:
                                                                        _model
                                                                            .rootModel,
                                                                    child:
                                                                        LabelFormWidget(
                                                                      label:
                                                                          'Prix plat',
                                                                      isRequired:
                                                                          false,
                                                                    ),
                                                                  );
                                                                }),
                                                              ),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Expanded(
                                                                  child:
                                                                      Container(
                                                                    width: double
                                                                        .infinity,
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child:
                                                                        Container(
                                                                      width: double
                                                                          .infinity,
                                                                      child:
                                                                          TextFormField(
                                                                        controller:
                                                                            _model.prixPlatMinTextFieldTextController,
                                                                        focusNode:
                                                                            _model.prixPlatMinTextFieldFocusNode,
                                                                        autofocus:
                                                                            false,
                                                                        obscureText:
                                                                            false,
                                                                        decoration:
                                                                            InputDecoration(
                                                                          isDense:
                                                                              true,
                                                                          labelStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                font: GoogleFonts.poppins(
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                          hintText:
                                                                              'Min',
                                                                          hintStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                font: GoogleFonts.poppins(
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                          enabledBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: Color(0x00000000),
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          focusedBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: Color(0x00000000),
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          errorBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).error,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          focusedErrorBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).error,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          filled:
                                                                              true,
                                                                          fillColor:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.poppins(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                        maxLines:
                                                                            null,
                                                                        keyboardType: const TextInputType
                                                                            .numberWithOptions(
                                                                            decimal:
                                                                                true),
                                                                        cursorColor:
                                                                            FlutterFlowTheme.of(context).primaryText,
                                                                        validator: _model
                                                                            .prixPlatMinTextFieldTextControllerValidator
                                                                            .asValidator(context),
                                                                        inputFormatters: [
                                                                          FilteringTextInputFormatter.allow(
                                                                              RegExp('^[0-9\\-,.]+\$'))
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Expanded(
                                                                  child:
                                                                      Container(
                                                                    width: double
                                                                        .infinity,
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child:
                                                                        Container(
                                                                      width: double
                                                                          .infinity,
                                                                      child:
                                                                          TextFormField(
                                                                        controller:
                                                                            _model.prixPlatMaxTextFieldTextController,
                                                                        focusNode:
                                                                            _model.prixPlatMaxTextFieldFocusNode,
                                                                        autofocus:
                                                                            false,
                                                                        obscureText:
                                                                            false,
                                                                        decoration:
                                                                            InputDecoration(
                                                                          isDense:
                                                                              true,
                                                                          labelStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                font: GoogleFonts.poppins(
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                          hintText:
                                                                              'Max',
                                                                          hintStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                font: GoogleFonts.poppins(
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                          enabledBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: Color(0x00000000),
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          focusedBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: Color(0x00000000),
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          errorBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).error,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          focusedErrorBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).error,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          filled:
                                                                              true,
                                                                          fillColor:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.poppins(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                        maxLines:
                                                                            null,
                                                                        keyboardType: const TextInputType
                                                                            .numberWithOptions(
                                                                            decimal:
                                                                                true),
                                                                        cursorColor:
                                                                            FlutterFlowTheme.of(context).primaryText,
                                                                        validator: _model
                                                                            .prixPlatMaxTextFieldTextControllerValidator
                                                                            .asValidator(context),
                                                                        inputFormatters: [
                                                                          FilteringTextInputFormatter.allow(
                                                                              RegExp('^[0-9\\-,.]+\$'))
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  width: 10.0)),
                                                            ),
                                                          ].divide(SizedBox(
                                                              height: 5.0)),
                                                        ),
                                                      ),
                                                      if (_model
                                                              .promotionsState !=
                                                          null)
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              wrapWithModel(
                                                                model: _model
                                                                    .labelFormModel7,
                                                                updateCallback: () =>
                                                                    safeSetState(
                                                                        () {}),
                                                                child: Builder(
                                                                    builder:
                                                                        (_) {
                                                                  return DebugFlutterFlowModelContext(
                                                                    rootModel:
                                                                        _model
                                                                            .rootModel,
                                                                    child:
                                                                        LabelFormWidget(
                                                                      label:
                                                                          'Promotions',
                                                                      isRequired:
                                                                          false,
                                                                    ),
                                                                  );
                                                                }),
                                                              ),
                                                              Container(
                                                                width: double
                                                                    .infinity,
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child:
                                                                    Container(
                                                                  width: double
                                                                      .infinity,
                                                                  height: 40.0,
                                                                  child: custom_widgets
                                                                      .MultipleDropdownWidget(
                                                                    width: double
                                                                        .infinity,
                                                                    height:
                                                                        40.0,
                                                                    hintText:
                                                                        'Sélectionner',
                                                                    searchHintText:
                                                                        'Rechercher',
                                                                    icon: Icon(
                                                                      Icons
                                                                          .keyboard_arrow_down,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                    ),
                                                                    maxHeight:
                                                                        300.0,
                                                                    fillColor: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryBackground,
                                                                    elevation:
                                                                        2.0,
                                                                    borderWidth:
                                                                        0.0,
                                                                    borderRadius:
                                                                        8.0,
                                                                    borderColor:
                                                                        Colors
                                                                            .transparent,
                                                                    hidesUnderline:
                                                                        true,
                                                                    disabled:
                                                                        false,
                                                                    isOverButton:
                                                                        false,
                                                                    isSearchable:
                                                                        true,
                                                                    options: _model
                                                                        .promotionsState!
                                                                        .content
                                                                        .map((e) => e
                                                                            .id)
                                                                        .toList()
                                                                        .sortedList(
                                                                            keyOf: (e) =>
                                                                                e,
                                                                            desc:
                                                                                false),
                                                                    optionLabels: _model
                                                                        .promotionsState
                                                                        ?.content
                                                                        ?.map((e) => e
                                                                            .nomPromotion)
                                                                        .toList()
                                                                        ?.sortedList(
                                                                            keyOf: (e) =>
                                                                                e,
                                                                            desc:
                                                                                false),
                                                                    selectedValue:
                                                                        _model
                                                                            .promotionSelectedState,
                                                                    onChanged:
                                                                        (value) async {
                                                                      _model.promotionSelectedState = value!
                                                                          .toList()
                                                                          .cast<
                                                                              int>();
                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                                  ),
                                                                ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                height: 5.0)),
                                                          ),
                                                        ),
                                                    ].divide(
                                                        SizedBox(height: 20.0)),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 20.0)),
                                        ),
                                      ].addToStart(SizedBox(height: 20.0)),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      if (_model.loadingState == true)
                        Expanded(
                          child: Align(
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Container(
                              decoration: BoxDecoration(),
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Container(
                                width: 30.0,
                                height: 30.0,
                                child: custom_widgets.LoadingProgressWidget(
                                  width: 30.0,
                                  height: 30.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
