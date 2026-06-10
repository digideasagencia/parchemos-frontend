// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DataRoleBasicStruct extends FFFirebaseStruct {
  DataRoleBasicStruct({
    List<DocumentReference>? favoritesStores,
    List<DocumentReference>? favoritesEvents,
    DateTime? birthday,
    String? gender,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _favoritesStores = favoritesStores,
        _favoritesEvents = favoritesEvents,
        _birthday = birthday,
        _gender = gender,
        super(firestoreUtilData);

  // "favoritesStores" field.
  List<DocumentReference>? _favoritesStores;
  List<DocumentReference> get favoritesStores => _favoritesStores ?? const [];
  set favoritesStores(List<DocumentReference>? val) => _favoritesStores = val;

  void updateFavoritesStores(Function(List<DocumentReference>) updateFn) {
    updateFn(_favoritesStores ??= []);
  }

  bool hasFavoritesStores() => _favoritesStores != null;

  // "favoritesEvents" field.
  List<DocumentReference>? _favoritesEvents;
  List<DocumentReference> get favoritesEvents => _favoritesEvents ?? const [];
  set favoritesEvents(List<DocumentReference>? val) => _favoritesEvents = val;

  void updateFavoritesEvents(Function(List<DocumentReference>) updateFn) {
    updateFn(_favoritesEvents ??= []);
  }

  bool hasFavoritesEvents() => _favoritesEvents != null;

  // "birthday" field.
  DateTime? _birthday;
  DateTime? get birthday => _birthday;
  set birthday(DateTime? val) => _birthday = val;

  bool hasBirthday() => _birthday != null;

  // "gender" field.
  String? _gender;
  String get gender => _gender ?? '';
  set gender(String? val) => _gender = val;

  bool hasGender() => _gender != null;

  static DataRoleBasicStruct fromMap(Map<String, dynamic> data) =>
      DataRoleBasicStruct(
        favoritesStores: getDataList(data['favoritesStores']),
        favoritesEvents: getDataList(data['favoritesEvents']),
        birthday: data['birthday'] as DateTime?,
        gender: data['gender'] as String?,
      );

  static DataRoleBasicStruct? maybeFromMap(dynamic data) => data is Map
      ? DataRoleBasicStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'favoritesStores': _favoritesStores,
        'favoritesEvents': _favoritesEvents,
        'birthday': _birthday,
        'gender': _gender,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'favoritesStores': serializeParam(
          _favoritesStores,
          ParamType.DocumentReference,
          isList: true,
        ),
        'favoritesEvents': serializeParam(
          _favoritesEvents,
          ParamType.DocumentReference,
          isList: true,
        ),
        'birthday': serializeParam(
          _birthday,
          ParamType.DateTime,
        ),
        'gender': serializeParam(
          _gender,
          ParamType.String,
        ),
      }.withoutNulls;

  static DataRoleBasicStruct fromSerializableMap(Map<String, dynamic> data) =>
      DataRoleBasicStruct(
        favoritesStores: deserializeParam<DocumentReference>(
          data['favoritesStores'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['stores'],
        ),
        favoritesEvents: deserializeParam<DocumentReference>(
          data['favoritesEvents'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['events'],
        ),
        birthday: deserializeParam(
          data['birthday'],
          ParamType.DateTime,
          false,
        ),
        gender: deserializeParam(
          data['gender'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'DataRoleBasicStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is DataRoleBasicStruct &&
        listEquality.equals(favoritesStores, other.favoritesStores) &&
        listEquality.equals(favoritesEvents, other.favoritesEvents) &&
        birthday == other.birthday &&
        gender == other.gender;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([favoritesStores, favoritesEvents, birthday, gender]);
}

DataRoleBasicStruct createDataRoleBasicStruct({
  DateTime? birthday,
  String? gender,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DataRoleBasicStruct(
      birthday: birthday,
      gender: gender,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DataRoleBasicStruct? updateDataRoleBasicStruct(
  DataRoleBasicStruct? dataRoleBasic, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    dataRoleBasic
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDataRoleBasicStructData(
  Map<String, dynamic> firestoreData,
  DataRoleBasicStruct? dataRoleBasic,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (dataRoleBasic == null) {
    return;
  }
  if (dataRoleBasic.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && dataRoleBasic.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final dataRoleBasicData =
      getDataRoleBasicFirestoreData(dataRoleBasic, forFieldValue);
  final nestedData =
      dataRoleBasicData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = dataRoleBasic.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDataRoleBasicFirestoreData(
  DataRoleBasicStruct? dataRoleBasic, [
  bool forFieldValue = false,
]) {
  if (dataRoleBasic == null) {
    return {};
  }
  final firestoreData = mapToFirestore(dataRoleBasic.toMap());

  // Add any Firestore field values
  mapToFirestore(dataRoleBasic.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDataRoleBasicListFirestoreData(
  List<DataRoleBasicStruct>? dataRoleBasics,
) =>
    dataRoleBasics
        ?.map((e) => getDataRoleBasicFirestoreData(e, true))
        .toList() ??
    [];
