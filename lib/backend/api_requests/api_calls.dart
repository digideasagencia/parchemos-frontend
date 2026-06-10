import 'dart:convert';
import 'dart:typed_data';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class GetTotalCarCall {
  static Future<ApiCallResponse> call({
    String? uidStore = '',
    List<String>? uidItemsList,
    String? token = '',
  }) async {
    final uidItems = _serializeList(uidItemsList);

    final ffApiRequestBody = '''
{
  "uidStore": "${escapeStringForJson(uidStore)}",
  "uidItems": ${uidItems}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'getTotalCar',
      apiUrl:
          'https://us-central1-parchemos-app-3f3b7.cloudfunctions.net/calculateCartTotal',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? total(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.total''',
      ));
}

class GetBannersCall {
  static Future<ApiCallResponse> call({
    String? latitud = '',
    String? longitud = '',
    String? token = '',
  }) async {
    final ffApiRequestBody = '''
{
    "latitud": "${escapeStringForJson(latitud)}",
    "longitud": "${escapeStringForJson(longitud)}"
  }''';
    return ApiManager.instance.makeApiCall(
      callName: 'getBanners',
      apiUrl:
          'https://us-central1-parchemos-app-3f3b7.cloudfunctions.net/getNearbyBanners',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? listIdBanners(dynamic response) => getJsonField(
        response,
        r'''$.bannersCercanos''',
        true,
      ) as List?;
}

class GetContestEventsCall {
  static Future<ApiCallResponse> call({
    String? latitud = '',
    String? longitud = '',
    String? token = '',
    double? ratioKM,
  }) async {
    final ffApiRequestBody = '''
{
  "latitud": "${escapeStringForJson(latitud)}",
  "longitud": "${escapeStringForJson(longitud)}",
  "ratioKM": ${ratioKM}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'getContestEvents',
      apiUrl:
          'https://us-central1-parchemos-app-3f3b7.cloudfunctions.net/findNearestOpenContestEvent',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? image(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.image''',
      ));
  static String? blurhash(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.blurhash''',
      ));
  static String? idDocument(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.idDocument''',
      ));
}

class CloseContestEventCall {
  static Future<ApiCallResponse> call({
    String? idContestEvents = '',
    String? token = '',
  }) async {
    final ffApiRequestBody = '''
{
  "idContestEvents": "${escapeStringForJson(idContestEvents)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Close Contest Event',
      apiUrl:
          'https://us-central1-parchemos-app-3f3b7.cloudfunctions.net/closeContestEvent',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
