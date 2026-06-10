// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DataConfigurationStoreStruct extends FFFirebaseStruct {
  DataConfigurationStoreStruct({
    bool? redirectWhatsapp,
    String? redirectOtherLink,
    bool? isOnline,
    String? instagram,
    String? tiktok,
    String? whatsapp,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _redirectWhatsapp = redirectWhatsapp,
        _redirectOtherLink = redirectOtherLink,
        _isOnline = isOnline,
        _instagram = instagram,
        _tiktok = tiktok,
        _whatsapp = whatsapp,
        super(firestoreUtilData);

  // "redirectWhatsapp" field.
  bool? _redirectWhatsapp;
  bool get redirectWhatsapp => _redirectWhatsapp ?? false;
  set redirectWhatsapp(bool? val) => _redirectWhatsapp = val;

  bool hasRedirectWhatsapp() => _redirectWhatsapp != null;

  // "redirectOtherLink" field.
  String? _redirectOtherLink;
  String get redirectOtherLink => _redirectOtherLink ?? '';
  set redirectOtherLink(String? val) => _redirectOtherLink = val;

  bool hasRedirectOtherLink() => _redirectOtherLink != null;

  // "isOnline" field.
  bool? _isOnline;
  bool get isOnline => _isOnline ?? false;
  set isOnline(bool? val) => _isOnline = val;

  bool hasIsOnline() => _isOnline != null;

  // "instagram" field.
  String? _instagram;
  String get instagram => _instagram ?? '';
  set instagram(String? val) => _instagram = val;

  bool hasInstagram() => _instagram != null;

  // "tiktok" field.
  String? _tiktok;
  String get tiktok => _tiktok ?? '';
  set tiktok(String? val) => _tiktok = val;

  bool hasTiktok() => _tiktok != null;

  // "whatsapp" field.
  String? _whatsapp;
  String get whatsapp => _whatsapp ?? '';
  set whatsapp(String? val) => _whatsapp = val;

  bool hasWhatsapp() => _whatsapp != null;

  static DataConfigurationStoreStruct fromMap(Map<String, dynamic> data) =>
      DataConfigurationStoreStruct(
        redirectWhatsapp: data['redirectWhatsapp'] as bool?,
        redirectOtherLink: data['redirectOtherLink'] as String?,
        isOnline: data['isOnline'] as bool?,
        instagram: data['instagram'] as String?,
        tiktok: data['tiktok'] as String?,
        whatsapp: data['whatsapp'] as String?,
      );

  static DataConfigurationStoreStruct? maybeFromMap(dynamic data) => data is Map
      ? DataConfigurationStoreStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'redirectWhatsapp': _redirectWhatsapp,
        'redirectOtherLink': _redirectOtherLink,
        'isOnline': _isOnline,
        'instagram': _instagram,
        'tiktok': _tiktok,
        'whatsapp': _whatsapp,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'redirectWhatsapp': serializeParam(
          _redirectWhatsapp,
          ParamType.bool,
        ),
        'redirectOtherLink': serializeParam(
          _redirectOtherLink,
          ParamType.String,
        ),
        'isOnline': serializeParam(
          _isOnline,
          ParamType.bool,
        ),
        'instagram': serializeParam(
          _instagram,
          ParamType.String,
        ),
        'tiktok': serializeParam(
          _tiktok,
          ParamType.String,
        ),
        'whatsapp': serializeParam(
          _whatsapp,
          ParamType.String,
        ),
      }.withoutNulls;

  static DataConfigurationStoreStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      DataConfigurationStoreStruct(
        redirectWhatsapp: deserializeParam(
          data['redirectWhatsapp'],
          ParamType.bool,
          false,
        ),
        redirectOtherLink: deserializeParam(
          data['redirectOtherLink'],
          ParamType.String,
          false,
        ),
        isOnline: deserializeParam(
          data['isOnline'],
          ParamType.bool,
          false,
        ),
        instagram: deserializeParam(
          data['instagram'],
          ParamType.String,
          false,
        ),
        tiktok: deserializeParam(
          data['tiktok'],
          ParamType.String,
          false,
        ),
        whatsapp: deserializeParam(
          data['whatsapp'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'DataConfigurationStoreStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DataConfigurationStoreStruct &&
        redirectWhatsapp == other.redirectWhatsapp &&
        redirectOtherLink == other.redirectOtherLink &&
        isOnline == other.isOnline &&
        instagram == other.instagram &&
        tiktok == other.tiktok &&
        whatsapp == other.whatsapp;
  }

  @override
  int get hashCode => const ListEquality().hash([
        redirectWhatsapp,
        redirectOtherLink,
        isOnline,
        instagram,
        tiktok,
        whatsapp
      ]);
}

DataConfigurationStoreStruct createDataConfigurationStoreStruct({
  bool? redirectWhatsapp,
  String? redirectOtherLink,
  bool? isOnline,
  String? instagram,
  String? tiktok,
  String? whatsapp,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DataConfigurationStoreStruct(
      redirectWhatsapp: redirectWhatsapp,
      redirectOtherLink: redirectOtherLink,
      isOnline: isOnline,
      instagram: instagram,
      tiktok: tiktok,
      whatsapp: whatsapp,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DataConfigurationStoreStruct? updateDataConfigurationStoreStruct(
  DataConfigurationStoreStruct? dataConfigurationStore, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    dataConfigurationStore
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDataConfigurationStoreStructData(
  Map<String, dynamic> firestoreData,
  DataConfigurationStoreStruct? dataConfigurationStore,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (dataConfigurationStore == null) {
    return;
  }
  if (dataConfigurationStore.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue &&
      dataConfigurationStore.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final dataConfigurationStoreData = getDataConfigurationStoreFirestoreData(
      dataConfigurationStore, forFieldValue);
  final nestedData =
      dataConfigurationStoreData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      dataConfigurationStore.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDataConfigurationStoreFirestoreData(
  DataConfigurationStoreStruct? dataConfigurationStore, [
  bool forFieldValue = false,
]) {
  if (dataConfigurationStore == null) {
    return {};
  }
  final firestoreData = mapToFirestore(dataConfigurationStore.toMap());

  // Add any Firestore field values
  mapToFirestore(dataConfigurationStore.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDataConfigurationStoreListFirestoreData(
  List<DataConfigurationStoreStruct>? dataConfigurationStores,
) =>
    dataConfigurationStores
        ?.map((e) => getDataConfigurationStoreFirestoreData(e, true))
        .toList() ??
    [];
