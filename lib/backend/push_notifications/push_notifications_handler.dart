import 'dart:async';
import 'dart:convert';

import 'serialization_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '../../flutter_flow/flutter_flow_util.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../index.dart';
import '../../main.dart';

final _handledMessageIds = <String?>{};

class PushNotificationsHandler extends StatefulWidget {
  const PushNotificationsHandler({Key? key, required this.child})
      : super(key: key);

  final Widget child;

  @override
  _PushNotificationsHandlerState createState() =>
      _PushNotificationsHandlerState();
}

class _PushNotificationsHandlerState extends State<PushNotificationsHandler> {
  bool _loading = false;

  Future handleOpenedPushNotification() async {
    if (isWeb) {
      return;
    }

    final notification = await FirebaseMessaging.instance.getInitialMessage();
    if (notification != null) {
      await _handlePushNotification(notification);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(_handlePushNotification);
  }

  Future _handlePushNotification(RemoteMessage message) async {
    if (_handledMessageIds.contains(message.messageId)) {
      return;
    }
    _handledMessageIds.add(message.messageId);

    safeSetState(() => _loading = true);
    try {
      final initialPageName = message.data['initialPageName'] as String;
      final initialParameterData = getInitialParameterData(message.data);
      final parametersBuilder = parametersBuilderMap[initialPageName];
      if (parametersBuilder != null) {
        final parameterData = await parametersBuilder(initialParameterData);
        if (mounted) {
          context.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        } else {
          appNavigatorKey.currentContext?.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        }
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      safeSetState(() => _loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      handleOpenedPushNotification();
    });
  }

  @override
  Widget build(BuildContext context) => _loading
      ? Container(
          color: Colors.transparent,
          child: Image.asset(
            'assets/images/Parchemos_poster.png',
            fit: BoxFit.cover,
          ),
        )
      : widget.child;
}

class ParameterData {
  const ParameterData(
      {this.requiredParams = const {}, this.allParams = const {}});
  final Map<String, String?> requiredParams;
  final Map<String, dynamic> allParams;

  Map<String, String> get pathParameters => Map.fromEntries(
        requiredParams.entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
  Map<String, dynamic> get extra => Map.fromEntries(
        allParams.entries.where((e) => e.value != null),
      );

  static Future<ParameterData> Function(Map<String, dynamic>) none() =>
      (data) async => ParameterData();
}

final parametersBuilderMap =
    <String, Future<ParameterData> Function(Map<String, dynamic>)>{
  'Login': ParameterData.none(),
  'onboardingScreen': ParameterData.none(),
  'Home': ParameterData.none(),
  'Profile': ParameterData.none(),
  'completeProfile': ParameterData.none(),
  'EditProfile': ParameterData.none(),
  'ValidateRoleHome': ParameterData.none(),
  'HomeUsersAdmin': ParameterData.none(),
  'PanelStores': ParameterData.none(),
  'PanelStorePreAfiliate': ParameterData.none(),
  'PanelAttractions': ParameterData.none(),
  'PanelNewStore': ParameterData.none(),
  'PreregisterStore': ParameterData.none(),
  'ConfirmationPreregister': ParameterData.none(),
  'PanelNewAttraction': ParameterData.none(),
  'PanelCategories': ParameterData.none(),
  'ProfileStore': (data) async => ParameterData(
        allParams: {
          'documentStore': await getDocumentParameter<StoresRecord>(
              data, 'documentStore', StoresRecord.fromSnapshot),
        },
      ),
  'ProfileAttraction': (data) async => ParameterData(
        allParams: {
          'refAttraction':
              getParameter<DocumentReference>(data, 'refAttraction'),
        },
      ),
  'PanelBanners': ParameterData.none(),
  'PanelNewBanner': ParameterData.none(),
  'ProfileCategorieApp': (data) async => ParameterData(
        allParams: {
          'documentCategorie': await getDocumentParameter<CategoriesRecord>(
              data, 'documentCategorie', CategoriesRecord.fromSnapshot),
        },
      ),
  'PanelNewProduct': (data) async => ParameterData(
        allParams: {
          'documentStore': await getDocumentParameter<StoresRecord>(
              data, 'documentStore', StoresRecord.fromSnapshot),
        },
      ),
  'DetailsProduct': (data) async => ParameterData(
        allParams: {
          'refProduct': getParameter<DocumentReference>(data, 'refProduct'),
        },
      ),
  'Stores': ParameterData.none(),
  'SearchStore': (data) async => ParameterData(
        allParams: {
          'termSearch': getParameter<String>(data, 'termSearch'),
        },
      ),
  'Attractions': ParameterData.none(),
  'SearchAttractions': (data) async => ParameterData(
        allParams: {
          'termSearch': getParameter<String>(data, 'termSearch'),
        },
      ),
  'MapAttractions': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'Favorites': ParameterData.none(),
  'StoresForCategorie': (data) async => ParameterData(
        allParams: {
          'documentCategorie': await getDocumentParameter<CategoriesRecord>(
              data, 'documentCategorie', CategoriesRecord.fromSnapshot),
        },
      ),
  'AttractionsForCategorie': (data) async => ParameterData(
        allParams: {
          'documentCategorie': await getDocumentParameter<CategoriesRecord>(
              data, 'documentCategorie', CategoriesRecord.fromSnapshot),
        },
      ),
  'PanelEditStore': (data) async => ParameterData(
        allParams: {
          'documentStore': await getDocumentParameter<StoresRecord>(
              data, 'documentStore', StoresRecord.fromSnapshot),
        },
      ),
  'PanelProfileStorePre-register': (data) async => ParameterData(
        allParams: {
          'documentPreregisterStore':
              await getDocumentParameter<PreRegisterStoreRecord>(
                  data,
                  'documentPreregisterStore',
                  PreRegisterStoreRecord.fromSnapshot),
        },
      ),
  'PanelEditAttraction': (data) async => ParameterData(
        allParams: {
          'documentAttraction': await getDocumentParameter<EventsRecord>(
              data, 'documentAttraction', EventsRecord.fromSnapshot),
        },
      ),
  'PanelEditProduct': (data) async => ParameterData(
        allParams: {
          'documentProduct': await getDocumentParameter<ItemsRecord>(
              data, 'documentProduct', ItemsRecord.fromSnapshot),
        },
      ),
  'MyCar': (data) async => ParameterData(
        allParams: {
          'showBtnBack': getParameter<bool>(data, 'showBtnBack'),
        },
      ),
  'RecoveryPassword': ParameterData.none(),
  'PanelEditBanner': (data) async => ParameterData(
        allParams: {
          'documentPublicity':
              await getDocumentParameter<ImagesPublicityRecord>(data,
                  'documentPublicity', ImagesPublicityRecord.fromSnapshot),
        },
      ),
  'ChangeMyLocation': ParameterData.none(),
  'PanelEvents': ParameterData.none(),
  'PanelNewEvent': ParameterData.none(),
  'PanelEditContestEvent': (data) async => ParameterData(
        allParams: {
          'documentContestEvent':
              await getDocumentParameter<ContestEventsRecord>(data,
                  'documentContestEvent', ContestEventsRecord.fromSnapshot),
        },
      ),
  'DetailsContestEvent': (data) async => ParameterData(
        allParams: {
          'documentContestEvent':
              await getDocumentParameter<ContestEventsRecord>(data,
                  'documentContestEvent', ContestEventsRecord.fromSnapshot),
        },
      ),
  'detailsParticipantContestEvent': (data) async => ParameterData(
        allParams: {
          'documentParticipant': await getDocumentParameter<ParticipantsRecord>(
              data, 'documentParticipant', ParticipantsRecord.fromSnapshot),
          'documentContestEvent':
              await getDocumentParameter<ContestEventsRecord>(data,
                  'documentContestEvent', ContestEventsRecord.fromSnapshot),
        },
      ),
};

Map<String, dynamic> getInitialParameterData(Map<String, dynamic> data) {
  try {
    final parameterDataStr = data['parameterData'];
    if (parameterDataStr == null ||
        parameterDataStr is! String ||
        parameterDataStr.isEmpty) {
      return {};
    }
    return jsonDecode(parameterDataStr) as Map<String, dynamic>;
  } catch (e) {
    print('Error parsing parameter data: $e');
    return {};
  }
}
