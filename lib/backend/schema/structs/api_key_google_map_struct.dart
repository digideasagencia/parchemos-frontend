// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ApiKeyGoogleMapStruct extends FFFirebaseStruct {
  ApiKeyGoogleMapStruct({
    String? web,
    String? ios,
    String? android,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _web = web,
        _ios = ios,
        _android = android,
        super(firestoreUtilData);

  // "web" field.
  String? _web;
  String get web => _web ?? '';
  set web(String? val) => _web = val;

  bool hasWeb() => _web != null;

  // "ios" field.
  String? _ios;
  String get ios => _ios ?? '';
  set ios(String? val) => _ios = val;

  bool hasIos() => _ios != null;

  // "android" field.
  String? _android;
  String get android => _android ?? '';
  set android(String? val) => _android = val;

  bool hasAndroid() => _android != null;

  static ApiKeyGoogleMapStruct fromMap(Map<String, dynamic> data) =>
      ApiKeyGoogleMapStruct(
        web: data['web'] as String?,
        ios: data['ios'] as String?,
        android: data['android'] as String?,
      );

  static ApiKeyGoogleMapStruct? maybeFromMap(dynamic data) => data is Map
      ? ApiKeyGoogleMapStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'web': _web,
        'ios': _ios,
        'android': _android,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'web': serializeParam(
          _web,
          ParamType.String,
        ),
        'ios': serializeParam(
          _ios,
          ParamType.String,
        ),
        'android': serializeParam(
          _android,
          ParamType.String,
        ),
      }.withoutNulls;

  static ApiKeyGoogleMapStruct fromSerializableMap(Map<String, dynamic> data) =>
      ApiKeyGoogleMapStruct(
        web: deserializeParam(
          data['web'],
          ParamType.String,
          false,
        ),
        ios: deserializeParam(
          data['ios'],
          ParamType.String,
          false,
        ),
        android: deserializeParam(
          data['android'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ApiKeyGoogleMapStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ApiKeyGoogleMapStruct &&
        web == other.web &&
        ios == other.ios &&
        android == other.android;
  }

  @override
  int get hashCode => const ListEquality().hash([web, ios, android]);
}

ApiKeyGoogleMapStruct createApiKeyGoogleMapStruct({
  String? web,
  String? ios,
  String? android,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ApiKeyGoogleMapStruct(
      web: web,
      ios: ios,
      android: android,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ApiKeyGoogleMapStruct? updateApiKeyGoogleMapStruct(
  ApiKeyGoogleMapStruct? apiKeyGoogleMap, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    apiKeyGoogleMap
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addApiKeyGoogleMapStructData(
  Map<String, dynamic> firestoreData,
  ApiKeyGoogleMapStruct? apiKeyGoogleMap,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (apiKeyGoogleMap == null) {
    return;
  }
  if (apiKeyGoogleMap.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && apiKeyGoogleMap.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final apiKeyGoogleMapData =
      getApiKeyGoogleMapFirestoreData(apiKeyGoogleMap, forFieldValue);
  final nestedData =
      apiKeyGoogleMapData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = apiKeyGoogleMap.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getApiKeyGoogleMapFirestoreData(
  ApiKeyGoogleMapStruct? apiKeyGoogleMap, [
  bool forFieldValue = false,
]) {
  if (apiKeyGoogleMap == null) {
    return {};
  }
  final firestoreData = mapToFirestore(apiKeyGoogleMap.toMap());

  // Add any Firestore field values
  mapToFirestore(apiKeyGoogleMap.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getApiKeyGoogleMapListFirestoreData(
  List<ApiKeyGoogleMapStruct>? apiKeyGoogleMaps,
) =>
    apiKeyGoogleMaps
        ?.map((e) => getApiKeyGoogleMapFirestoreData(e, true))
        .toList() ??
    [];
