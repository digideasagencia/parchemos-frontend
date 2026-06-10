import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';

import '/auth/base_auth_user_provider.dart';

import '/backend/push_notifications/push_notifications_handler.dart'
    show PushNotificationsHandler;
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

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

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
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? NavBarPage() : OnboardingScreenWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => appStateNotifier.loggedIn
              ? NavBarPage()
              : OnboardingScreenWidget(),
          routes: [
            FFRoute(
              name: LoginWidget.routeName,
              path: LoginWidget.routePath,
              builder: (context, params) => LoginWidget(),
            ),
            FFRoute(
              name: OnboardingScreenWidget.routeName,
              path: OnboardingScreenWidget.routePath,
              builder: (context, params) => OnboardingScreenWidget(),
            ),
            FFRoute(
              name: HomeWidget.routeName,
              path: HomeWidget.routePath,
              requireAuth: true,
              builder: (context, params) => params.isEmpty
                  ? NavBarPage(initialPage: 'Home')
                  : HomeWidget(),
            ),
            FFRoute(
              name: ProfileWidget.routeName,
              path: ProfileWidget.routePath,
              requireAuth: true,
              builder: (context, params) => ProfileWidget(),
            ),
            FFRoute(
              name: CompleteProfileWidget.routeName,
              path: CompleteProfileWidget.routePath,
              requireAuth: true,
              builder: (context, params) => CompleteProfileWidget(),
            ),
            FFRoute(
              name: EditProfileWidget.routeName,
              path: EditProfileWidget.routePath,
              requireAuth: true,
              builder: (context, params) => EditProfileWidget(),
            ),
            FFRoute(
              name: ValidateRoleHomeWidget.routeName,
              path: ValidateRoleHomeWidget.routePath,
              requireAuth: true,
              builder: (context, params) => ValidateRoleHomeWidget(),
            ),
            FFRoute(
              name: HomeUsersAdminWidget.routeName,
              path: HomeUsersAdminWidget.routePath,
              requireAuth: true,
              builder: (context, params) => HomeUsersAdminWidget(),
            ),
            FFRoute(
              name: PanelStoresWidget.routeName,
              path: PanelStoresWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PanelStoresWidget(),
            ),
            FFRoute(
              name: PanelStorePreAfiliateWidget.routeName,
              path: PanelStorePreAfiliateWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PanelStorePreAfiliateWidget(),
            ),
            FFRoute(
              name: PanelAttractionsWidget.routeName,
              path: PanelAttractionsWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PanelAttractionsWidget(),
            ),
            FFRoute(
              name: PanelNewStoreWidget.routeName,
              path: PanelNewStoreWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PanelNewStoreWidget(),
            ),
            FFRoute(
              name: PreregisterStoreWidget.routeName,
              path: PreregisterStoreWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PreregisterStoreWidget(),
            ),
            FFRoute(
              name: ConfirmationPreregisterWidget.routeName,
              path: ConfirmationPreregisterWidget.routePath,
              requireAuth: true,
              builder: (context, params) => ConfirmationPreregisterWidget(),
            ),
            FFRoute(
              name: PanelNewAttractionWidget.routeName,
              path: PanelNewAttractionWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PanelNewAttractionWidget(),
            ),
            FFRoute(
              name: PanelCategoriesWidget.routeName,
              path: PanelCategoriesWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PanelCategoriesWidget(),
            ),
            FFRoute(
              name: ProfileStoreWidget.routeName,
              path: ProfileStoreWidget.routePath,
              requireAuth: true,
              asyncParams: {
                'documentStore': getDoc(['stores'], StoresRecord.fromSnapshot),
              },
              builder: (context, params) => ProfileStoreWidget(
                documentStore: params.getParam(
                  'documentStore',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: ProfileAttractionWidget.routeName,
              path: ProfileAttractionWidget.routePath,
              requireAuth: true,
              builder: (context, params) => ProfileAttractionWidget(
                refAttraction: params.getParam(
                  'refAttraction',
                  ParamType.DocumentReference,
                  isList: false,
                  collectionNamePath: ['events'],
                ),
              ),
            ),
            FFRoute(
              name: PanelBannersWidget.routeName,
              path: PanelBannersWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PanelBannersWidget(),
            ),
            FFRoute(
              name: PanelNewBannerWidget.routeName,
              path: PanelNewBannerWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PanelNewBannerWidget(),
            ),
            FFRoute(
              name: ProfileCategorieAppWidget.routeName,
              path: ProfileCategorieAppWidget.routePath,
              requireAuth: true,
              asyncParams: {
                'documentCategorie':
                    getDoc(['categories'], CategoriesRecord.fromSnapshot),
              },
              builder: (context, params) => ProfileCategorieAppWidget(
                documentCategorie: params.getParam(
                  'documentCategorie',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: PanelNewProductWidget.routeName,
              path: PanelNewProductWidget.routePath,
              requireAuth: true,
              asyncParams: {
                'documentStore': getDoc(['stores'], StoresRecord.fromSnapshot),
              },
              builder: (context, params) => PanelNewProductWidget(
                documentStore: params.getParam(
                  'documentStore',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: DetailsProductWidget.routeName,
              path: DetailsProductWidget.routePath,
              requireAuth: true,
              builder: (context, params) => DetailsProductWidget(
                refProduct: params.getParam(
                  'refProduct',
                  ParamType.DocumentReference,
                  isList: false,
                  collectionNamePath: ['stores', 'items'],
                ),
              ),
            ),
            FFRoute(
              name: StoresWidget.routeName,
              path: StoresWidget.routePath,
              requireAuth: true,
              builder: (context, params) => params.isEmpty
                  ? NavBarPage(initialPage: 'Stores')
                  : StoresWidget(),
            ),
            FFRoute(
              name: SearchStoreWidget.routeName,
              path: SearchStoreWidget.routePath,
              requireAuth: true,
              builder: (context, params) => SearchStoreWidget(
                termSearch: params.getParam(
                  'termSearch',
                  ParamType.String,
                ),
              ),
            ),
            FFRoute(
              name: AttractionsWidget.routeName,
              path: AttractionsWidget.routePath,
              requireAuth: true,
              builder: (context, params) => params.isEmpty
                  ? NavBarPage(initialPage: 'Attractions')
                  : AttractionsWidget(),
            ),
            FFRoute(
              name: SearchAttractionsWidget.routeName,
              path: SearchAttractionsWidget.routePath,
              requireAuth: true,
              builder: (context, params) => SearchAttractionsWidget(
                termSearch: params.getParam(
                  'termSearch',
                  ParamType.String,
                ),
              ),
            ),
            FFRoute(
              name: MapAttractionsWidget.routeName,
              path: MapAttractionsWidget.routePath,
              requireAuth: true,
              asyncParams: {
                'listAttractions':
                    getDocList(['events'], EventsRecord.fromSnapshot),
              },
              builder: (context, params) => MapAttractionsWidget(
                listAttractions: params.getParam<EventsRecord>(
                  'listAttractions',
                  ParamType.Document,
                  isList: true,
                ),
              ),
            ),
            FFRoute(
              name: FavoritesWidget.routeName,
              path: FavoritesWidget.routePath,
              builder: (context, params) => params.isEmpty
                  ? NavBarPage(initialPage: 'Favorites')
                  : FavoritesWidget(),
            ),
            FFRoute(
              name: StoresForCategorieWidget.routeName,
              path: StoresForCategorieWidget.routePath,
              requireAuth: true,
              asyncParams: {
                'documentCategorie':
                    getDoc(['categories'], CategoriesRecord.fromSnapshot),
              },
              builder: (context, params) => StoresForCategorieWidget(
                documentCategorie: params.getParam(
                  'documentCategorie',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: AttractionsForCategorieWidget.routeName,
              path: AttractionsForCategorieWidget.routePath,
              requireAuth: true,
              asyncParams: {
                'documentCategorie':
                    getDoc(['categories'], CategoriesRecord.fromSnapshot),
              },
              builder: (context, params) => AttractionsForCategorieWidget(
                documentCategorie: params.getParam(
                  'documentCategorie',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: PanelEditStoreWidget.routeName,
              path: PanelEditStoreWidget.routePath,
              requireAuth: true,
              asyncParams: {
                'documentStore': getDoc(['stores'], StoresRecord.fromSnapshot),
              },
              builder: (context, params) => PanelEditStoreWidget(
                documentStore: params.getParam(
                  'documentStore',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: PanelProfileStorePreRegisterWidget.routeName,
              path: PanelProfileStorePreRegisterWidget.routePath,
              requireAuth: true,
              asyncParams: {
                'documentPreregisterStore': getDoc(
                    ['preRegisterStore'], PreRegisterStoreRecord.fromSnapshot),
              },
              builder: (context, params) => PanelProfileStorePreRegisterWidget(
                documentPreregisterStore: params.getParam(
                  'documentPreregisterStore',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: PanelEditAttractionWidget.routeName,
              path: PanelEditAttractionWidget.routePath,
              requireAuth: true,
              asyncParams: {
                'documentAttraction':
                    getDoc(['events'], EventsRecord.fromSnapshot),
              },
              builder: (context, params) => PanelEditAttractionWidget(
                documentAttraction: params.getParam(
                  'documentAttraction',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: PanelEditProductWidget.routeName,
              path: PanelEditProductWidget.routePath,
              requireAuth: true,
              asyncParams: {
                'documentProduct':
                    getDoc(['stores', 'items'], ItemsRecord.fromSnapshot),
              },
              builder: (context, params) => PanelEditProductWidget(
                documentProduct: params.getParam(
                  'documentProduct',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: MyCarWidget.routeName,
              path: MyCarWidget.routePath,
              requireAuth: true,
              builder: (context, params) => params.isEmpty
                  ? NavBarPage(initialPage: 'MyCar')
                  : MyCarWidget(
                      showBtnBack: params.getParam(
                        'showBtnBack',
                        ParamType.bool,
                      ),
                    ),
            ),
            FFRoute(
              name: RecoveryPasswordWidget.routeName,
              path: RecoveryPasswordWidget.routePath,
              builder: (context, params) => RecoveryPasswordWidget(),
            ),
            FFRoute(
              name: PanelEditBannerWidget.routeName,
              path: PanelEditBannerWidget.routePath,
              requireAuth: true,
              asyncParams: {
                'documentPublicity': getDoc(
                    ['imagesPublicity'], ImagesPublicityRecord.fromSnapshot),
              },
              builder: (context, params) => PanelEditBannerWidget(
                documentPublicity: params.getParam(
                  'documentPublicity',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: ChangeMyLocationWidget.routeName,
              path: ChangeMyLocationWidget.routePath,
              requireAuth: true,
              builder: (context, params) => ChangeMyLocationWidget(),
            ),
            FFRoute(
              name: PanelEventsWidget.routeName,
              path: PanelEventsWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PanelEventsWidget(),
            ),
            FFRoute(
              name: PanelNewEventWidget.routeName,
              path: PanelNewEventWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PanelNewEventWidget(),
            ),
            FFRoute(
              name: PanelEditContestEventWidget.routeName,
              path: PanelEditContestEventWidget.routePath,
              requireAuth: true,
              asyncParams: {
                'documentContestEvent':
                    getDoc(['contestEvents'], ContestEventsRecord.fromSnapshot),
              },
              builder: (context, params) => PanelEditContestEventWidget(
                documentContestEvent: params.getParam(
                  'documentContestEvent',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: DetailsContestEventWidget.routeName,
              path: DetailsContestEventWidget.routePath,
              requireAuth: true,
              asyncParams: {
                'documentContestEvent':
                    getDoc(['contestEvents'], ContestEventsRecord.fromSnapshot),
              },
              builder: (context, params) => DetailsContestEventWidget(
                documentContestEvent: params.getParam(
                  'documentContestEvent',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: DetailsParticipantContestEventWidget.routeName,
              path: DetailsParticipantContestEventWidget.routePath,
              requireAuth: true,
              asyncParams: {
                'documentParticipant': getDoc(['contestEvents', 'participants'],
                    ParticipantsRecord.fromSnapshot),
                'documentContestEvent':
                    getDoc(['contestEvents'], ContestEventsRecord.fromSnapshot),
              },
              builder: (context, params) =>
                  DetailsParticipantContestEventWidget(
                documentParticipant: params.getParam(
                  'documentParticipant',
                  ParamType.Document,
                ),
                documentContestEvent: params.getParam(
                  'documentContestEvent',
                  ParamType.Document,
                ),
              ),
            )
          ].map((r) => r.toRoute(appStateNotifier)).toList(),
        ),
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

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

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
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
    List<String>? collectionNamePath,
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
      collectionNamePath: collectionNamePath,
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
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/onboardingScreen';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: Colors.transparent,
                  child: Image.asset(
                    'assets/images/Parchemos_poster.png',
                    fit: BoxFit.cover,
                  ),
                )
              : PushNotificationsHandler(child: page);

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  name: state.name,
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
              : MaterialPage(
                  key: state.pageKey, name: state.name, child: child);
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
