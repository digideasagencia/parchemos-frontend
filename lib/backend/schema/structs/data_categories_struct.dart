// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DataCategoriesStruct extends FFFirebaseStruct {
  DataCategoriesStruct({
    String? id,
    String? label,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _label = label,
        super(firestoreUtilData);

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  // "label" field.
  String? _label;
  String get label => _label ?? '';
  set label(String? val) => _label = val;

  bool hasLabel() => _label != null;

  static DataCategoriesStruct fromMap(Map<String, dynamic> data) =>
      DataCategoriesStruct(
        id: data['id'] as String?,
        label: data['label'] as String?,
      );

  static DataCategoriesStruct? maybeFromMap(dynamic data) => data is Map
      ? DataCategoriesStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'label': _label,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.String,
        ),
        'label': serializeParam(
          _label,
          ParamType.String,
        ),
      }.withoutNulls;

  static DataCategoriesStruct fromSerializableMap(Map<String, dynamic> data) =>
      DataCategoriesStruct(
        id: deserializeParam(
          data['id'],
          ParamType.String,
          false,
        ),
        label: deserializeParam(
          data['label'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'DataCategoriesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DataCategoriesStruct &&
        id == other.id &&
        label == other.label;
  }

  @override
  int get hashCode => const ListEquality().hash([id, label]);
}

DataCategoriesStruct createDataCategoriesStruct({
  String? id,
  String? label,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DataCategoriesStruct(
      id: id,
      label: label,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DataCategoriesStruct? updateDataCategoriesStruct(
  DataCategoriesStruct? dataCategories, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    dataCategories
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDataCategoriesStructData(
  Map<String, dynamic> firestoreData,
  DataCategoriesStruct? dataCategories,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (dataCategories == null) {
    return;
  }
  if (dataCategories.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && dataCategories.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final dataCategoriesData =
      getDataCategoriesFirestoreData(dataCategories, forFieldValue);
  final nestedData =
      dataCategoriesData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = dataCategories.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDataCategoriesFirestoreData(
  DataCategoriesStruct? dataCategories, [
  bool forFieldValue = false,
]) {
  if (dataCategories == null) {
    return {};
  }
  final firestoreData = mapToFirestore(dataCategories.toMap());

  // Add any Firestore field values
  mapToFirestore(dataCategories.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDataCategoriesListFirestoreData(
  List<DataCategoriesStruct>? dataCategoriess,
) =>
    dataCategoriess
        ?.map((e) => getDataCategoriesFirestoreData(e, true))
        .toList() ??
    [];
