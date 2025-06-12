import '/backend/schema/structs/index.dart';
import '/components/boolean_field_component/boolean_field_component_widget.dart';
import '/components/label_form/label_form_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/night_mode_button/night_mode_button_widget.dart';
import '/components/password_text_field_component/password_text_field_component_widget.dart';
import '/components/primary_button/primary_button_widget.dart';
import '/components/secondary_button/secondary_button_widget.dart';
import '/components/text_field_component/text_field_component_widget.dart';
import '/components/user_profile_component/user_profile_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'profile_page_model.dart';
export 'profile_page_model.dart';

class ProfilePageWidget extends StatefulWidget {
  const ProfilePageWidget({super.key});

  static String routeName = 'ProfilePage';
  static String routePath = '/profilePage';

  @override
  State<ProfilePageWidget> createState() => _ProfilePageWidgetState();
}

class _ProfilePageWidgetState extends State<ProfilePageWidget> with RouteAware {
  late ProfilePageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfilePageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (FFAppState().token != null && FFAppState().token != '') {
        _model.loadingState = true;
        safeSetState(() {});
        await Future.wait([
          Future(() async {
            await actions.getRolesApiAction(
              (data) async {
                _model.rolesState = data;
                safeSetState(() {});
              },
              (message) async {},
              0,
            );
          }),
          Future(() async {
            await actions.getUserByIdApiAction(
              (data) async {
                _model.userState = data;
                safeSetState(() {});
                await Future.wait([
                  Future(() async {
                    safeSetState(() {
                      _model.usernameTextFieldComponentModel.textController
                          ?.text = _model.userState!.nomUtilisateur;
                    });
                  }),
                  Future(() async {
                    safeSetState(() {
                      _model.nomTextFieldComponentModel.textController?.text =
                          _model.userState!.nom;
                    });
                  }),
                  Future(() async {
                    safeSetState(() {
                      _model.prenomTextFieldComponentModel.textController
                          ?.text = _model.userState!.prenom;
                    });
                  }),
                  Future(() async {
                    safeSetState(() {
                      _model.emailTextFieldComponentModel.textController?.text =
                          _model.userState!.email;
                    });
                  }),
                  Future(() async {
                    _model.birthdateSelectedState = functions
                        .dateTimeParseFunction(_model.userState?.dateNaissance);
                    safeSetState(() {});
                  }),
                  Future(() async {
                    safeSetState(() {
                      _model.actifBooleanFieldComponentModel.switchValue =
                          _model.userState!.actif;
                    });
                  }),
                  Future(() async {
                    _model.roleSelectedState = _model.userState?.role?.id;
                    safeSetState(() {});
                  }),
                  Future(() async {
                    await actions.imageUrlToFFUploadedFileAction(
                      data.imageProfil,
                      (file) async {
                        _model.photoLogoFile = file;
                        safeSetState(() {});
                      },
                    );
                  }),
                ]);
              },
              (message) async {},
              FFAppState().user.id,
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
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);

    _model.dispose();

    super.dispose();
  }

  @override
  void didUpdateWidget(ProfilePageWidget oldWidget) {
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
                    selectedPageIndex: 3,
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
                              Padding(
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
                                          Container(
                                            width: 88.7,
                                            height: 88.2,
                                            decoration: BoxDecoration(),
                                            child: Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Stack(
                                                alignment: AlignmentDirectional(
                                                    0.0, 0.0),
                                                children: [
                                                  Container(
                                                    width: 64.77,
                                                    height: 90.0,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              14.0),
                                                    ),
                                                    child: Stack(
                                                      children: [
                                                        Container(
                                                          width: 80.0,
                                                          height: 65.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryBackground,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        80.0),
                                                          ),
                                                          child: Icon(
                                                            Icons.person,
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                            size: 24.0,
                                                          ),
                                                        ),
                                                        if (_model.userState
                                                                    ?.imageProfil !=
                                                                null &&
                                                            _model.userState
                                                                    ?.imageProfil !=
                                                                '')
                                                          Container(
                                                            width: 80.0,
                                                            height: 65.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          60.0),
                                                            ),
                                                            child: ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          60.0),
                                                              child:
                                                                  Image.network(
                                                                '${_model.userState?.imageProfil}',
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ),
                                                          ),
                                                      ],
                                                    ),
                                                  ),
                                                  if (_model
                                                          .photoProfilLoadingState ==
                                                      false)
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              0.61, 0.6),
                                                      child:
                                                          FlutterFlowIconButton(
                                                        borderRadius: 60.0,
                                                        buttonSize: 30.0,
                                                        fillColor: FFAppState()
                                                            .primaryColor,
                                                        icon: Icon(
                                                          Icons.edit,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .info,
                                                          size: 15.0,
                                                        ),
                                                        onPressed: () async {
                                                          await actions
                                                              .pickPhotosAction(
                                                            context,
                                                            (file) async {
                                                              _model.photoProfilLoadingState =
                                                                  true;
                                                              safeSetState(
                                                                  () {});
                                                              await actions
                                                                  .updateUserPhotoProfilApiAction(
                                                                () async {},
                                                                (message) async {},
                                                                FFAppState()
                                                                    .user
                                                                    .id,
                                                                file,
                                                              );
                                                              _model.photoProfilLoadingState =
                                                                  false;
                                                              safeSetState(
                                                                  () {});
                                                              await actions
                                                                  .getUserByIdApiAction(
                                                                (data) async {
                                                                  _model.userState =
                                                                      data;
                                                                  safeSetState(
                                                                      () {});
                                                                  await Future
                                                                      .wait([
                                                                    Future(
                                                                        () async {
                                                                      safeSetState(
                                                                          () {
                                                                        _model
                                                                            .usernameTextFieldComponentModel
                                                                            .textController
                                                                            ?.text = _model.userState!.nomUtilisateur;
                                                                      });
                                                                    }),
                                                                    Future(
                                                                        () async {
                                                                      safeSetState(
                                                                          () {
                                                                        _model
                                                                            .nomTextFieldComponentModel
                                                                            .textController
                                                                            ?.text = _model.userState!.nom;
                                                                      });
                                                                    }),
                                                                    Future(
                                                                        () async {
                                                                      safeSetState(
                                                                          () {
                                                                        _model
                                                                            .prenomTextFieldComponentModel
                                                                            .textController
                                                                            ?.text = _model.userState!.prenom;
                                                                      });
                                                                    }),
                                                                    Future(
                                                                        () async {
                                                                      safeSetState(
                                                                          () {
                                                                        _model
                                                                            .emailTextFieldComponentModel
                                                                            .textController
                                                                            ?.text = _model.userState!.email;
                                                                      });
                                                                    }),
                                                                    Future(
                                                                        () async {
                                                                      _model.birthdateSelectedState = functions.dateTimeParseFunction(_model
                                                                          .userState
                                                                          ?.dateNaissance);
                                                                      safeSetState(
                                                                          () {});
                                                                    }),
                                                                    Future(
                                                                        () async {
                                                                      safeSetState(
                                                                          () {
                                                                        _model.actifBooleanFieldComponentModel.switchValue = _model
                                                                            .userState!
                                                                            .actif;
                                                                      });
                                                                    }),
                                                                    Future(
                                                                        () async {
                                                                      _model.roleSelectedState = _model
                                                                          .userState
                                                                          ?.role
                                                                          ?.id;
                                                                      safeSetState(
                                                                          () {});
                                                                    }),
                                                                    Future(
                                                                        () async {
                                                                      await actions
                                                                          .imageUrlToFFUploadedFileAction(
                                                                        data.imageProfil,
                                                                        (file) async {
                                                                          _model.photoLogoFile =
                                                                              file;
                                                                          safeSetState(
                                                                              () {});
                                                                        },
                                                                      );
                                                                    }),
                                                                  ]);
                                                                },
                                                                (message) async {},
                                                                FFAppState()
                                                                    .user
                                                                    .id,
                                                              );
                                                            },
                                                            (message) async {},
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  if (_model
                                                          .photoProfilLoadingState ==
                                                      true)
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              0.61, 0.6),
                                                      child: Container(
                                                        width: 35.0,
                                                        height: 35.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      60.0),
                                                        ),
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsets.all(
                                                                    6.0),
                                                            child: Container(
                                                              width: 25.0,
                                                              height: 25.0,
                                                              child: custom_widgets
                                                                  .LoadingProgressWidget(
                                                                width: 25.0,
                                                                height: 25.0,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Mon profil',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .headlineMedium
                                                      .override(
                                                        font:
                                                            GoogleFonts.poppins(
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
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 4.0, 0.0, 0.0),
                                                  child: Text(
                                                    'Vous trouverez ci-dessous les détails du profil',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .labelMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .poppins(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 10.0)),
                                      ),
                                    ),
                                    Expanded(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Flexible(
                                            child: wrapWithModel(
                                              model:
                                                  _model.nightModeButtonModel,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: Builder(builder: (_) {
                                                return DebugFlutterFlowModelContext(
                                                  rootModel: _model.rootModel,
                                                  child:
                                                      NightModeButtonWidget(),
                                                );
                                              }),
                                            ),
                                          ),
                                          Flexible(
                                            child: wrapWithModel(
                                              model: _model
                                                  .userProfileComponentModel,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: Builder(builder: (_) {
                                                return DebugFlutterFlowModelContext(
                                                  rootModel: _model.rootModel,
                                                  child:
                                                      UserProfileComponentWidget(),
                                                );
                                              }),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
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
                                          model:
                                              _model.cancelSecondaryButtonModel,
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
                                                                .usernameTextFieldComponentModel
                                                                .textController
                                                                ?.text =
                                                            _model.userState!
                                                                .nomUtilisateur;
                                                      });
                                                    }),
                                                    Future(() async {
                                                      safeSetState(() {
                                                        _model
                                                                .nomTextFieldComponentModel
                                                                .textController
                                                                ?.text =
                                                            _model
                                                                .userState!.nom;
                                                      });
                                                    }),
                                                    Future(() async {
                                                      safeSetState(() {
                                                        _model
                                                                .prenomTextFieldComponentModel
                                                                .textController
                                                                ?.text =
                                                            _model.userState!
                                                                .prenom;
                                                      });
                                                    }),
                                                    Future(() async {
                                                      safeSetState(() {
                                                        _model
                                                                .emailTextFieldComponentModel
                                                                .textController
                                                                ?.text =
                                                            _model.userState!
                                                                .email;
                                                      });
                                                    }),
                                                    Future(() async {
                                                      _model.birthdateSelectedState =
                                                          functions
                                                              .dateTimeParseFunction(
                                                                  _model
                                                                      .userState
                                                                      ?.dateNaissance);
                                                      safeSetState(() {});
                                                    }),
                                                    Future(() async {
                                                      safeSetState(() {
                                                        _model.actifBooleanFieldComponentModel
                                                                .switchValue =
                                                            _model.userState!
                                                                .actif;
                                                      });
                                                    }),
                                                    Future(() async {
                                                      _model.roleSelectedState =
                                                          _model.userState?.role
                                                              ?.id;
                                                      safeSetState(() {});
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
                                                    if (_model
                                                            .passwordTextFieldComponentModel
                                                            .textController
                                                            .text ==
                                                        _model
                                                            .cPasswordTextFieldComponentModel
                                                            .textController
                                                            .text) {
                                                      if (_model
                                                              .roleSelectedState !=
                                                          null) {
                                                        await actions
                                                            .updateUserApiAction(
                                                          UtilisateurStruct(
                                                            nomUtilisateur: _model
                                                                .usernameTextFieldComponentModel
                                                                .textController
                                                                .text,
                                                            motDePasse: _model
                                                                .passwordTextFieldComponentModel
                                                                .textController
                                                                .text,
                                                            email: _model
                                                                .emailTextFieldComponentModel
                                                                .textController
                                                                .text,
                                                            prenom: _model
                                                                .prenomTextFieldComponentModel
                                                                .textController
                                                                .text,
                                                            nom: _model
                                                                .nomTextFieldComponentModel
                                                                .textController
                                                                .text,
                                                            dateNaissance: functions
                                                                .toDateServerFunction(
                                                                    _model
                                                                        .birthdateSelectedState),
                                                            actif: _model
                                                                .actifBooleanFieldComponentModel
                                                                .switchValue,
                                                            role: RoleStruct(
                                                              id: _model
                                                                  .roleSelectedState,
                                                            ),
                                                            id: FFAppState()
                                                                .user
                                                                .id,
                                                          ),
                                                          () async {
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .showSnackBar(
                                                              SnackBar(
                                                                content: Text(
                                                                  'Profil a été modifié avec succès',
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .info,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodySmall
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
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
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .showSnackBar(
                                                              SnackBar(
                                                                content: Text(
                                                                  'Une erreur s\'est produite lors de la modification',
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .info,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodySmall
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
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
                                                          _model.rolesState,
                                                          FFAppState().user.id,
                                                          _model.photoLogoFile,
                                                        );
                                                      } else {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              'Choisissez un rôle pour continuer',
                                                              style: TextStyle(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .info,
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
                                                    } else {
                                                      ScaffoldMessenger.of(
                                                              context)
                                                          .showSnackBar(
                                                        SnackBar(
                                                          content: Text(
                                                            'Le mot de passe ne correspond pas',
                                                            style: TextStyle(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .info,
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
                                        Card(
                                          clipBehavior:
                                              Clip.antiAliasWithSaveLayer,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryBackground,
                                          elevation: 2.0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          child: Padding(
                                            padding: EdgeInsets.all(20.0),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Form(
                                                  key: _model.formKey,
                                                  autovalidateMode:
                                                      AutovalidateMode.disabled,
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
                                                              'Informations générales',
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
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          Expanded(
                                                            child: Container(
                                                              width: double
                                                                  .infinity,
                                                              decoration:
                                                                  BoxDecoration(),
                                                              child:
                                                                  wrapWithModel(
                                                                model: _model
                                                                    .usernameTextFieldComponentModel,
                                                                updateCallback: () =>
                                                                    safeSetState(
                                                                        () {}),
                                                                updateOnChange:
                                                                    true,
                                                                child: Builder(
                                                                    builder:
                                                                        (_) {
                                                                  return DebugFlutterFlowModelContext(
                                                                    rootModel:
                                                                        _model
                                                                            .rootModel,
                                                                    child:
                                                                        TextFieldComponentWidget(
                                                                      label:
                                                                          'Nom d\'utilisateur',
                                                                      hintText:
                                                                          'Nom d\'utilisateur',
                                                                      isRequired:
                                                                          true,
                                                                    ),
                                                                  );
                                                                }),
                                                              ),
                                                            ),
                                                          ),
                                                          Expanded(
                                                            child: Container(
                                                              width: double
                                                                  .infinity,
                                                              decoration:
                                                                  BoxDecoration(),
                                                              child:
                                                                  wrapWithModel(
                                                                model: _model
                                                                    .nomTextFieldComponentModel,
                                                                updateCallback: () =>
                                                                    safeSetState(
                                                                        () {}),
                                                                updateOnChange:
                                                                    true,
                                                                child: Builder(
                                                                    builder:
                                                                        (_) {
                                                                  return DebugFlutterFlowModelContext(
                                                                    rootModel:
                                                                        _model
                                                                            .rootModel,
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
                                                        ].divide(SizedBox(
                                                            width: 20.0)),
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          Expanded(
                                                            child: Container(
                                                              width: double
                                                                  .infinity,
                                                              decoration:
                                                                  BoxDecoration(),
                                                              child:
                                                                  wrapWithModel(
                                                                model: _model
                                                                    .prenomTextFieldComponentModel,
                                                                updateCallback: () =>
                                                                    safeSetState(
                                                                        () {}),
                                                                updateOnChange:
                                                                    true,
                                                                child: Builder(
                                                                    builder:
                                                                        (_) {
                                                                  return DebugFlutterFlowModelContext(
                                                                    rootModel:
                                                                        _model
                                                                            .rootModel,
                                                                    child:
                                                                        TextFieldComponentWidget(
                                                                      label:
                                                                          'Prénom',
                                                                      hintText:
                                                                          'Prénom',
                                                                      isRequired:
                                                                          true,
                                                                    ),
                                                                  );
                                                                }),
                                                              ),
                                                            ),
                                                          ),
                                                          Expanded(
                                                            child: Container(
                                                              width: double
                                                                  .infinity,
                                                              decoration:
                                                                  BoxDecoration(),
                                                              child:
                                                                  wrapWithModel(
                                                                model: _model
                                                                    .emailTextFieldComponentModel,
                                                                updateCallback: () =>
                                                                    safeSetState(
                                                                        () {}),
                                                                updateOnChange:
                                                                    true,
                                                                child: Builder(
                                                                    builder:
                                                                        (_) {
                                                                  return DebugFlutterFlowModelContext(
                                                                    rootModel:
                                                                        _model
                                                                            .rootModel,
                                                                    child:
                                                                        TextFieldComponentWidget(
                                                                      label:
                                                                          'Email',
                                                                      hintText:
                                                                          'Email',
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
                                                            MainAxisSize.min,
                                                        children: [
                                                          Expanded(
                                                            child: Container(
                                                              width: double
                                                                  .infinity,
                                                              decoration:
                                                                  BoxDecoration(),
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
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
                                                                            _model.rootModel,
                                                                        child:
                                                                            LabelFormWidget(
                                                                          label:
                                                                              'Date de naissance',
                                                                          isRequired:
                                                                              false,
                                                                        ),
                                                                      );
                                                                    }),
                                                                  ),
                                                                  InkWell(
                                                                    splashColor:
                                                                        Colors
                                                                            .transparent,
                                                                    focusColor:
                                                                        Colors
                                                                            .transparent,
                                                                    hoverColor:
                                                                        Colors
                                                                            .transparent,
                                                                    highlightColor:
                                                                        Colors
                                                                            .transparent,
                                                                    onTap:
                                                                        () async {
                                                                      final _datePickedDate =
                                                                          await showDatePicker(
                                                                        context:
                                                                            context,
                                                                        initialDate:
                                                                            getCurrentTimestamp,
                                                                        firstDate:
                                                                            DateTime(1900),
                                                                        lastDate:
                                                                            getCurrentTimestamp,
                                                                        builder:
                                                                            (context,
                                                                                child) {
                                                                          return wrapInMaterialDatePickerTheme(
                                                                            context,
                                                                            child!,
                                                                            headerBackgroundColor:
                                                                                FlutterFlowTheme.of(context).primary,
                                                                            headerForegroundColor:
                                                                                FlutterFlowTheme.of(context).info,
                                                                            headerTextStyle: FlutterFlowTheme.of(context).headlineLarge.override(
                                                                                  font: GoogleFonts.poppins(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).headlineLarge.fontStyle,
                                                                                  ),
                                                                                  fontSize: 32.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).headlineLarge.fontStyle,
                                                                                ),
                                                                            pickerBackgroundColor:
                                                                                FlutterFlowTheme.of(context).secondaryBackground,
                                                                            pickerForegroundColor:
                                                                                FlutterFlowTheme.of(context).primaryText,
                                                                            selectedDateTimeBackgroundColor:
                                                                                FlutterFlowTheme.of(context).primary,
                                                                            selectedDateTimeForegroundColor:
                                                                                FlutterFlowTheme.of(context).info,
                                                                            actionButtonForegroundColor:
                                                                                FlutterFlowTheme.of(context).primaryText,
                                                                            iconSize:
                                                                                24.0,
                                                                          );
                                                                        },
                                                                      );

                                                                      if (_datePickedDate !=
                                                                          null) {
                                                                        safeSetState(
                                                                            () {
                                                                          _model.datePicked =
                                                                              DateTime(
                                                                            _datePickedDate.year,
                                                                            _datePickedDate.month,
                                                                            _datePickedDate.day,
                                                                          );
                                                                        });
                                                                      } else if (_model
                                                                              .datePicked !=
                                                                          null) {
                                                                        safeSetState(
                                                                            () {
                                                                          _model.datePicked =
                                                                              getCurrentTimestamp;
                                                                        });
                                                                      }
                                                                      _model.birthdateSelectedState =
                                                                          _model
                                                                              .datePicked;
                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                                    child:
                                                                        Container(
                                                                      width: double
                                                                          .infinity,
                                                                      height:
                                                                          45.0,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                      ),
                                                                      child:
                                                                          Align(
                                                                        alignment: AlignmentDirectional(
                                                                            -1.0,
                                                                            0.0),
                                                                        child:
                                                                            Padding(
                                                                          padding: EdgeInsetsDirectional.fromSTEB(
                                                                              12.0,
                                                                              0.0,
                                                                              0.0,
                                                                              0.0),
                                                                          child:
                                                                              Text(
                                                                            valueOrDefault<String>(
                                                                              dateTimeFormat(
                                                                                "d/M/y",
                                                                                _model.birthdateSelectedState,
                                                                                locale: FFLocalizations.of(context).languageCode,
                                                                              ),
                                                                              'Date',
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).labelMedium.override(
                                                                                  font: GoogleFonts.poppins(
                                                                                    fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                  ),
                                                                                  color: FlutterFlowTheme.of(context).primaryText,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                          Expanded(
                                                            child: Container(
                                                              width: double
                                                                  .infinity,
                                                              decoration:
                                                                  BoxDecoration(),
                                                              child:
                                                                  wrapWithModel(
                                                                model: _model
                                                                    .actifBooleanFieldComponentModel,
                                                                updateCallback: () =>
                                                                    safeSetState(
                                                                        () {}),
                                                                updateOnChange:
                                                                    true,
                                                                child: Builder(
                                                                    builder:
                                                                        (_) {
                                                                  return DebugFlutterFlowModelContext(
                                                                    rootModel:
                                                                        _model
                                                                            .rootModel,
                                                                    child:
                                                                        BooleanFieldComponentWidget(
                                                                      label:
                                                                          'Actif',
                                                                      hintText:
                                                                          'Actif',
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
                                                            MainAxisSize.min,
                                                        children: [
                                                          Expanded(
                                                            child: Container(
                                                              width: double
                                                                  .infinity,
                                                              child:
                                                                  wrapWithModel(
                                                                model: _model
                                                                    .passwordTextFieldComponentModel,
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
                                                                        PasswordTextFieldComponentWidget(
                                                                      label:
                                                                          'Mot de passe',
                                                                      hintText:
                                                                          'Mot de passe',
                                                                      isRequired:
                                                                          false,
                                                                    ),
                                                                  );
                                                                }),
                                                              ),
                                                            ),
                                                          ),
                                                          Expanded(
                                                            child: Container(
                                                              width: double
                                                                  .infinity,
                                                              decoration:
                                                                  BoxDecoration(),
                                                              child:
                                                                  wrapWithModel(
                                                                model: _model
                                                                    .cPasswordTextFieldComponentModel,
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
                                                                        PasswordTextFieldComponentWidget(
                                                                      label:
                                                                          'Confirmation',
                                                                      hintText:
                                                                          'Confirmation mot de passe',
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
                                                      if (_model.rolesState !=
                                                          null)
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Expanded(
                                                              child: Container(
                                                                width: double
                                                                    .infinity,
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child: Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: [
                                                                    wrapWithModel(
                                                                      model: _model
                                                                          .labelFormModel2,
                                                                      updateCallback:
                                                                          () =>
                                                                              safeSetState(() {}),
                                                                      child: Builder(
                                                                          builder:
                                                                              (_) {
                                                                        return DebugFlutterFlowModelContext(
                                                                          rootModel:
                                                                              _model.rootModel,
                                                                          child:
                                                                              LabelFormWidget(
                                                                            label:
                                                                                'Rôle',
                                                                            isRequired:
                                                                                true,
                                                                          ),
                                                                        );
                                                                      }),
                                                                    ),
                                                                    Container(
                                                                      width: double
                                                                          .infinity,
                                                                      height:
                                                                          40.0,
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
                                                                        icon:
                                                                            Icon(
                                                                          Icons
                                                                              .keyboard_arrow_down,
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryText,
                                                                        ),
                                                                        maxHeight:
                                                                            300.0,
                                                                        fillColor:
                                                                            FlutterFlowTheme.of(context).secondaryBackground,
                                                                        elevation:
                                                                            2.0,
                                                                        borderWidth:
                                                                            0.0,
                                                                        borderRadius:
                                                                            8.0,
                                                                        borderColor:
                                                                            Colors.transparent,
                                                                        hidesUnderline:
                                                                            true,
                                                                        disabled:
                                                                            FFAppState().user.role !=
                                                                                'SuperAdmin',
                                                                        isOverButton:
                                                                            false,
                                                                        isSearchable:
                                                                            true,
                                                                        selectedValue:
                                                                            _model.roleSelectedState,
                                                                        options: _model
                                                                            .rolesState!
                                                                            .content
                                                                            .map((e) =>
                                                                                e.id)
                                                                            .toList(),
                                                                        optionLabels: _model
                                                                            .rolesState
                                                                            ?.content
                                                                            ?.map((e) =>
                                                                                e.nom)
                                                                            .toList(),
                                                                        onChanged:
                                                                            (value) async {
                                                                          _model.roleSelectedState =
                                                                              value;
                                                                          safeSetState(
                                                                              () {});
                                                                        },
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: Container(
                                                                width: 100.0,
                                                                height: 40.0,
                                                                decoration:
                                                                    BoxDecoration(),
                                                              ),
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 20.0)),
                                                        ),
                                                      if (true == false)
                                                        Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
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
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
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
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).error,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            Container(
                                                              width: double
                                                                  .infinity,
                                                              height: 300.0,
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
                                                                      0.0, 0.0),
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .min,
                                                                children: [
                                                                  if (_model.photoLogoFile ==
                                                                          null ||
                                                                      (_model
                                                                              .photoLogoFile
                                                                              ?.bytes
                                                                              ?.isEmpty ??
                                                                          true))
                                                                    InkWell(
                                                                      splashColor:
                                                                          Colors
                                                                              .transparent,
                                                                      focusColor:
                                                                          Colors
                                                                              .transparent,
                                                                      hoverColor:
                                                                          Colors
                                                                              .transparent,
                                                                      highlightColor:
                                                                          Colors
                                                                              .transparent,
                                                                      onTap:
                                                                          () async {
                                                                        await actions
                                                                            .pickPhotosAction(
                                                                          context,
                                                                          (file) async {
                                                                            _model.photoLogoFile =
                                                                                file;
                                                                            safeSetState(() {});
                                                                          },
                                                                          (message) async {},
                                                                        );
                                                                      },
                                                                      child:
                                                                          Container(
                                                                        width:
                                                                            200.0,
                                                                        height:
                                                                            200.0,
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
                                                                              _model.photoLogoFile == null || (_model.photoLogoFile?.bytes?.isEmpty ?? true),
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
                                                                  if (_model.photoLogoFile !=
                                                                          null &&
                                                                      (_model
                                                                              .photoLogoFile
                                                                              ?.bytes
                                                                              ?.isNotEmpty ??
                                                                          false))
                                                                    Container(
                                                                      width:
                                                                          200.0,
                                                                      height:
                                                                          200.0,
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
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              color: FlutterFlowTheme.of(context).primaryBackground,
                                                                              borderRadius: BorderRadius.circular(8.0),
                                                                            ),
                                                                            child:
                                                                                ClipRRect(
                                                                              borderRadius: BorderRadius.circular(8.0),
                                                                              child: Image.memory(
                                                                                _model.photoLogoFile?.bytes ?? Uint8List.fromList([]),
                                                                                width: 180.0,
                                                                                height: 180.0,
                                                                                fit: BoxFit.cover,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          Align(
                                                                            alignment:
                                                                                AlignmentDirectional(1.0, -1.0),
                                                                            child:
                                                                                FlutterFlowIconButton(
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
                                                                                await actions.pickPhotosAction(
                                                                                  context,
                                                                                  (file) async {
                                                                                    _model.photoLogoFile = file;
                                                                                    safeSetState(() {});
                                                                                  },
                                                                                  (message) async {},
                                                                                );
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
                                                    ].divide(
                                                        SizedBox(height: 20.0)),
                                                  ),
                                                ),
                                              ].divide(SizedBox(height: 20.0)),
                                            ),
                                          ),
                                        ),
                                      ].addToStart(SizedBox(height: 20.0)),
                                    ),
                                  ),
                                ),
                              ),
                            ].addToEnd(SizedBox(height: 24.0)),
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
