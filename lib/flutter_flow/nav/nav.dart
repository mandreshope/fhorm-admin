import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

import '/backend/schema/structs/index.dart';

import '/main.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'serialization_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

const debugRouteLinkMap = {
  '/loginPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=LoginPage',
  '/splashPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=SplashPage',
  '/dashboardPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=DashboardPage',
  '/establishmentsPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentsPage',
  '/establishmentAddPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentAddPage',
  '/usersPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=UsersPage',
  '/usersAddPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=UsersAddPage',
  '/establishmentEditPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=EstablishmentEditPage',
  '/usersEditPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=UsersEditPage',
  '/rolesPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=RolesPage',
  '/regionsPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=RegionsPage',
  '/regionsAddPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=RegionsAddPage',
  '/regionsEditPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=RegionsEditPage',
  '/rolesAddPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=RolesAddPage',
  '/rolesEditPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=RolesEditPage',
  '/categoriesPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=CategoriesPage',
  '/categoriesAddPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=CategoriesAddPage',
  '/categoriesEditPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=CategoriesEditPage',
  '/resetPasswordPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ResetPasswordPage',
  '/resetPasswordConfirmationPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ResetPasswordConfirmationPage',
  '/themesPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ThemesPage',
  '/typeChambresPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=TypeChambresPage',
  '/typeChambresEditPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=TypeChambresEditPage',
  '/typeChambresAddPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=TypeChambresAddPage',
  '/profilePage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=ProfilePage',
  '/welcomeConfigPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=WelcomeConfigPage',
  '/typeCuisinesPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=TypeCuisinesPage',
  '/typeCuisinesEditPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=TypeCuisinesEditPage',
  '/typeCuisinesAddPage':
      'https://app.flutterflow.io/project/fhormadmin-4nw0px?tab=uiBuilder&page=TypeCuisinesAddPage'
};

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  bool showSplashImage = true;

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => SplashPageWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => SplashPageWidget(),
        ),
        FFRoute(
          name: LoginPageWidget.routeName,
          path: LoginPageWidget.routePath,
          builder: (context, params) => LoginPageWidget(),
        ),
        FFRoute(
          name: SplashPageWidget.routeName,
          path: SplashPageWidget.routePath,
          builder: (context, params) => SplashPageWidget(),
        ),
        FFRoute(
          name: DashboardPageWidget.routeName,
          path: DashboardPageWidget.routePath,
          builder: (context, params) => DashboardPageWidget(),
        ),
        FFRoute(
          name: EstablishmentsPageWidget.routeName,
          path: EstablishmentsPageWidget.routePath,
          builder: (context, params) => EstablishmentsPageWidget(),
        ),
        FFRoute(
          name: EstablishmentAddPageWidget.routeName,
          path: EstablishmentAddPageWidget.routePath,
          builder: (context, params) => EstablishmentAddPageWidget(),
        ),
        FFRoute(
          name: UsersPageWidget.routeName,
          path: UsersPageWidget.routePath,
          builder: (context, params) => UsersPageWidget(),
        ),
        FFRoute(
          name: UsersAddPageWidget.routeName,
          path: UsersAddPageWidget.routePath,
          builder: (context, params) => UsersAddPageWidget(),
        ),
        FFRoute(
          name: EstablishmentEditPageWidget.routeName,
          path: EstablishmentEditPageWidget.routePath,
          builder: (context, params) => EstablishmentEditPageWidget(
            id: params.getParam(
              'id',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: UsersEditPageWidget.routeName,
          path: UsersEditPageWidget.routePath,
          builder: (context, params) => UsersEditPageWidget(
            id: params.getParam(
              'id',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: RolesPageWidget.routeName,
          path: RolesPageWidget.routePath,
          builder: (context, params) => RolesPageWidget(),
        ),
        FFRoute(
          name: RegionsPageWidget.routeName,
          path: RegionsPageWidget.routePath,
          builder: (context, params) => RegionsPageWidget(),
        ),
        FFRoute(
          name: RegionsAddPageWidget.routeName,
          path: RegionsAddPageWidget.routePath,
          builder: (context, params) => RegionsAddPageWidget(),
        ),
        FFRoute(
          name: RegionsEditPageWidget.routeName,
          path: RegionsEditPageWidget.routePath,
          builder: (context, params) => RegionsEditPageWidget(
            id: params.getParam(
              'id',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: RolesAddPageWidget.routeName,
          path: RolesAddPageWidget.routePath,
          builder: (context, params) => RolesAddPageWidget(),
        ),
        FFRoute(
          name: RolesEditPageWidget.routeName,
          path: RolesEditPageWidget.routePath,
          builder: (context, params) => RolesEditPageWidget(
            id: params.getParam(
              'id',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: CategoriesPageWidget.routeName,
          path: CategoriesPageWidget.routePath,
          builder: (context, params) => CategoriesPageWidget(),
        ),
        FFRoute(
          name: CategoriesAddPageWidget.routeName,
          path: CategoriesAddPageWidget.routePath,
          builder: (context, params) => CategoriesAddPageWidget(),
        ),
        FFRoute(
          name: CategoriesEditPageWidget.routeName,
          path: CategoriesEditPageWidget.routePath,
          builder: (context, params) => CategoriesEditPageWidget(
            id: params.getParam(
              'id',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: ResetPasswordPageWidget.routeName,
          path: ResetPasswordPageWidget.routePath,
          builder: (context, params) => ResetPasswordPageWidget(),
        ),
        FFRoute(
          name: ResetPasswordConfirmationPageWidget.routeName,
          path: ResetPasswordConfirmationPageWidget.routePath,
          builder: (context, params) => ResetPasswordConfirmationPageWidget(
            user: params.getParam(
              'user',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ThemesPageWidget.routeName,
          path: ThemesPageWidget.routePath,
          builder: (context, params) => ThemesPageWidget(),
        ),
        FFRoute(
          name: TypeChambresPageWidget.routeName,
          path: TypeChambresPageWidget.routePath,
          builder: (context, params) => TypeChambresPageWidget(),
        ),
        FFRoute(
          name: TypeChambresEditPageWidget.routeName,
          path: TypeChambresEditPageWidget.routePath,
          builder: (context, params) => TypeChambresEditPageWidget(
            id: params.getParam(
              'id',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: TypeChambresAddPageWidget.routeName,
          path: TypeChambresAddPageWidget.routePath,
          builder: (context, params) => TypeChambresAddPageWidget(),
        ),
        FFRoute(
          name: ProfilePageWidget.routeName,
          path: ProfilePageWidget.routePath,
          builder: (context, params) => ProfilePageWidget(),
        ),
        FFRoute(
          name: WelcomeConfigPageWidget.routeName,
          path: WelcomeConfigPageWidget.routePath,
          builder: (context, params) => WelcomeConfigPageWidget(),
        ),
        FFRoute(
          name: TypeCuisinesPageWidget.routeName,
          path: TypeCuisinesPageWidget.routePath,
          builder: (context, params) => TypeCuisinesPageWidget(),
        ),
        FFRoute(
          name: TypeCuisinesEditPageWidget.routeName,
          path: TypeCuisinesEditPageWidget.routePath,
          builder: (context, params) => TypeCuisinesEditPageWidget(
            id: params.getParam(
              'id',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: TypeCuisinesAddPageWidget.routeName,
          path: TypeCuisinesAddPageWidget.routePath,
          builder: (context, params) => TypeCuisinesAddPageWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
      observers: [routeObserver],
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
