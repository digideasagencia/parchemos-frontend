// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DataEventPlannerStruct extends FFFirebaseStruct {
  DataEventPlannerStruct({
    DocumentReference? refUser,
    String? nameUser,
    String? photoUser,
    String? phoneNumber,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _refUser = refUser,
        _nameUser = nameUser,
        _photoUser = photoUser,
        _phoneNumber = phoneNumber,
        super(firestoreUtilData);

  // "refUser" field.
  DocumentReference? _refUser;
  DocumentReference? get refUser => _refUser;
  set refUser(DocumentReference? val) => _refUser = val;

  bool hasRefUser() => _refUser != null;

  // "nameUser" field.
  String? _nameUser;
  String get nameUser => _nameUser ?? '';
  set nameUser(String? val) => _nameUser = val;

  bool hasNameUser() => _nameUser != null;

  // "photoUser" field.
  String? _photoUser;
  String get photoUser => _photoUser ?? '';
  set photoUser(String? val) => _photoUser = val;

  bool hasPhotoUser() => _photoUser != null;

  // "phoneNumber" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  set phoneNumber(String? val) => _phoneNumber = val;

  bool hasPhoneNumber() => _phoneNumber != null;

  static DataEventPlannerStruct fromMap(Map<String, dynamic> data) =>
      DataEventPlannerStruct(
        refUser: data['refUser'] as DocumentReference?,
        nameUser: data['nameUser'] as String?,
        photoUser: data['photoUser'] as String?,
        phoneNumber: data['phoneNumber'] as String?,
      );

  static DataEventPlannerStruct? maybeFromMap(dynamic data) => data is Map
      ? DataEventPlannerStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'refUser': _refUser,
        'nameUser': _nameUser,
        'photoUser': _photoUser,
        'phoneNumber': _phoneNumber,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'refUser': serializeParam(
          _refUser,
          ParamType.DocumentReference,
        ),
        'nameUser': serializeParam(
          _nameUser,
          ParamType.String,
        ),
        'photoUser': serializeParam(
          _photoUser,
          ParamType.String,
        ),
        'phoneNumber': serializeParam(
          _phoneNumber,
          ParamType.String,
        ),
      }.withoutNulls;

  static DataEventPlannerStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      DataEventPlannerStruct(
        refUser: deserializeParam(
          data['refUser'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        nameUser: deserializeParam(
          data['nameUser'],
          ParamType.String,
          false,
        ),
        photoUser: deserializeParam(
          data['photoUser'],
          ParamType.String,
          false,
        ),
        phoneNumber: deserializeParam(
          data['phoneNumber'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'DataEventPlannerStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DataEventPlannerStruct &&
        refUser == other.refUser &&
        nameUser == other.nameUser &&
        photoUser == other.photoUser &&
        phoneNumber == other.phoneNumber;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([refUser, nameUser, photoUser, phoneNumber]);
}

DataEventPlannerStruct createDataEventPlannerStruct({
  DocumentReference? refUser,
  String? nameUser,
  String? photoUser,
  String? phoneNumber,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DataEventPlannerStruct(
      refUser: refUser,
      nameUser: nameUser,
      photoUser: photoUser,
      phoneNumber: phoneNumber,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DataEventPlannerStruct? updateDataEventPlannerStruct(
  DataEventPlannerStruct? dataEventPlanner, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    dataEventPlanner
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDataEventPlannerStructData(
  Map<String, dynamic> firestoreData,
  DataEventPlannerStruct? dataEventPlanner,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (dataEventPlanner == null) {
    return;
  }
  if (dataEventPlanner.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && dataEventPlanner.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final dataEventPlannerData =
      getDataEventPlannerFirestoreData(dataEventPlanner, forFieldValue);
  final nestedData =
      dataEventPlannerData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = dataEventPlanner.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDataEventPlannerFirestoreData(
  DataEventPlannerStruct? dataEventPlanner, [
  bool forFieldValue = false,
]) {
  if (dataEventPlanner == null) {
    return {};
  }
  final firestoreData = mapToFirestore(dataEventPlanner.toMap());

  // Add any Firestore field values
  mapToFirestore(dataEventPlanner.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDataEventPlannerListFirestoreData(
  List<DataEventPlannerStruct>? dataEventPlanners,
) =>
    dataEventPlanners
        ?.map((e) => getDataEventPlannerFirestoreData(e, true))
        .toList() ??
    [];
