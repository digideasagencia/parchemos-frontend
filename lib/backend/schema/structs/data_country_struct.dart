// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DataCountryStruct extends FFFirebaseStruct {
  DataCountryStruct({
    String? name,
    String? dialCode,
    String? code,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        _dialCode = dialCode,
        _code = code,
        super(firestoreUtilData);

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "dialCode" field.
  String? _dialCode;
  String get dialCode => _dialCode ?? '';
  set dialCode(String? val) => _dialCode = val;

  bool hasDialCode() => _dialCode != null;

  // "code" field.
  String? _code;
  String get code => _code ?? '';
  set code(String? val) => _code = val;

  bool hasCode() => _code != null;

  static DataCountryStruct fromMap(Map<String, dynamic> data) =>
      DataCountryStruct(
        name: data['name'] as String?,
        dialCode: data['dialCode'] as String?,
        code: data['code'] as String?,
      );

  static DataCountryStruct? maybeFromMap(dynamic data) => data is Map
      ? DataCountryStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'dialCode': _dialCode,
        'code': _code,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'dialCode': serializeParam(
          _dialCode,
          ParamType.String,
        ),
        'code': serializeParam(
          _code,
          ParamType.String,
        ),
      }.withoutNulls;

  static DataCountryStruct fromSerializableMap(Map<String, dynamic> data) =>
      DataCountryStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        dialCode: deserializeParam(
          data['dialCode'],
          ParamType.String,
          false,
        ),
        code: deserializeParam(
          data['code'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'DataCountryStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DataCountryStruct &&
        name == other.name &&
        dialCode == other.dialCode &&
        code == other.code;
  }

  @override
  int get hashCode => const ListEquality().hash([name, dialCode, code]);
}

DataCountryStruct createDataCountryStruct({
  String? name,
  String? dialCode,
  String? code,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DataCountryStruct(
      name: name,
      dialCode: dialCode,
      code: code,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DataCountryStruct? updateDataCountryStruct(
  DataCountryStruct? dataCountry, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    dataCountry
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDataCountryStructData(
  Map<String, dynamic> firestoreData,
  DataCountryStruct? dataCountry,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (dataCountry == null) {
    return;
  }
  if (dataCountry.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && dataCountry.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final dataCountryData =
      getDataCountryFirestoreData(dataCountry, forFieldValue);
  final nestedData =
      dataCountryData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = dataCountry.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDataCountryFirestoreData(
  DataCountryStruct? dataCountry, [
  bool forFieldValue = false,
]) {
  if (dataCountry == null) {
    return {};
  }
  final firestoreData = mapToFirestore(dataCountry.toMap());

  // Add any Firestore field values
  mapToFirestore(dataCountry.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDataCountryListFirestoreData(
  List<DataCountryStruct>? dataCountrys,
) =>
    dataCountrys?.map((e) => getDataCountryFirestoreData(e, true)).toList() ??
    [];
