// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DataPhoneStruct extends FFFirebaseStruct {
  DataPhoneStruct({
    String? phoneNumber,
    DataCountryStruct? dataCountryPhone,
    String? codeISO,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _phoneNumber = phoneNumber,
        _dataCountryPhone = dataCountryPhone,
        _codeISO = codeISO,
        super(firestoreUtilData);

  // "phoneNumber" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  set phoneNumber(String? val) => _phoneNumber = val;

  bool hasPhoneNumber() => _phoneNumber != null;

  // "dataCountryPhone" field.
  DataCountryStruct? _dataCountryPhone;
  DataCountryStruct get dataCountryPhone =>
      _dataCountryPhone ?? DataCountryStruct();
  set dataCountryPhone(DataCountryStruct? val) => _dataCountryPhone = val;

  void updateDataCountryPhone(Function(DataCountryStruct) updateFn) {
    updateFn(_dataCountryPhone ??= DataCountryStruct());
  }

  bool hasDataCountryPhone() => _dataCountryPhone != null;

  // "codeISO" field.
  String? _codeISO;
  String get codeISO => _codeISO ?? '';
  set codeISO(String? val) => _codeISO = val;

  bool hasCodeISO() => _codeISO != null;

  static DataPhoneStruct fromMap(Map<String, dynamic> data) => DataPhoneStruct(
        phoneNumber: data['phoneNumber'] as String?,
        dataCountryPhone: data['dataCountryPhone'] is DataCountryStruct
            ? data['dataCountryPhone']
            : DataCountryStruct.maybeFromMap(data['dataCountryPhone']),
        codeISO: data['codeISO'] as String?,
      );

  static DataPhoneStruct? maybeFromMap(dynamic data) => data is Map
      ? DataPhoneStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'phoneNumber': _phoneNumber,
        'dataCountryPhone': _dataCountryPhone?.toMap(),
        'codeISO': _codeISO,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'phoneNumber': serializeParam(
          _phoneNumber,
          ParamType.String,
        ),
        'dataCountryPhone': serializeParam(
          _dataCountryPhone,
          ParamType.DataStruct,
        ),
        'codeISO': serializeParam(
          _codeISO,
          ParamType.String,
        ),
      }.withoutNulls;

  static DataPhoneStruct fromSerializableMap(Map<String, dynamic> data) =>
      DataPhoneStruct(
        phoneNumber: deserializeParam(
          data['phoneNumber'],
          ParamType.String,
          false,
        ),
        dataCountryPhone: deserializeStructParam(
          data['dataCountryPhone'],
          ParamType.DataStruct,
          false,
          structBuilder: DataCountryStruct.fromSerializableMap,
        ),
        codeISO: deserializeParam(
          data['codeISO'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'DataPhoneStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DataPhoneStruct &&
        phoneNumber == other.phoneNumber &&
        dataCountryPhone == other.dataCountryPhone &&
        codeISO == other.codeISO;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([phoneNumber, dataCountryPhone, codeISO]);
}

DataPhoneStruct createDataPhoneStruct({
  String? phoneNumber,
  DataCountryStruct? dataCountryPhone,
  String? codeISO,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DataPhoneStruct(
      phoneNumber: phoneNumber,
      dataCountryPhone:
          dataCountryPhone ?? (clearUnsetFields ? DataCountryStruct() : null),
      codeISO: codeISO,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DataPhoneStruct? updateDataPhoneStruct(
  DataPhoneStruct? dataPhone, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    dataPhone
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDataPhoneStructData(
  Map<String, dynamic> firestoreData,
  DataPhoneStruct? dataPhone,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (dataPhone == null) {
    return;
  }
  if (dataPhone.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && dataPhone.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final dataPhoneData = getDataPhoneFirestoreData(dataPhone, forFieldValue);
  final nestedData = dataPhoneData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = dataPhone.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDataPhoneFirestoreData(
  DataPhoneStruct? dataPhone, [
  bool forFieldValue = false,
]) {
  if (dataPhone == null) {
    return {};
  }
  final firestoreData = mapToFirestore(dataPhone.toMap());

  // Handle nested data for "dataCountryPhone" field.
  addDataCountryStructData(
    firestoreData,
    dataPhone.hasDataCountryPhone() ? dataPhone.dataCountryPhone : null,
    'dataCountryPhone',
    forFieldValue,
  );

  // Add any Firestore field values
  mapToFirestore(dataPhone.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDataPhoneListFirestoreData(
  List<DataPhoneStruct>? dataPhones,
) =>
    dataPhones?.map((e) => getDataPhoneFirestoreData(e, true)).toList() ?? [];
