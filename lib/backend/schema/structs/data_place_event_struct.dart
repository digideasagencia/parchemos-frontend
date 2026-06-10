// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DataPlaceEventStruct extends FFFirebaseStruct {
  DataPlaceEventStruct({
    DataAddressStruct? address,
    String? name,
    bool? parking,
    bool? security,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _address = address,
        _name = name,
        _parking = parking,
        _security = security,
        super(firestoreUtilData);

  // "address" field.
  DataAddressStruct? _address;
  DataAddressStruct get address => _address ?? DataAddressStruct();
  set address(DataAddressStruct? val) => _address = val;

  void updateAddress(Function(DataAddressStruct) updateFn) {
    updateFn(_address ??= DataAddressStruct());
  }

  bool hasAddress() => _address != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "parking" field.
  bool? _parking;
  bool get parking => _parking ?? false;
  set parking(bool? val) => _parking = val;

  bool hasParking() => _parking != null;

  // "security" field.
  bool? _security;
  bool get security => _security ?? false;
  set security(bool? val) => _security = val;

  bool hasSecurity() => _security != null;

  static DataPlaceEventStruct fromMap(Map<String, dynamic> data) =>
      DataPlaceEventStruct(
        address: data['address'] is DataAddressStruct
            ? data['address']
            : DataAddressStruct.maybeFromMap(data['address']),
        name: data['name'] as String?,
        parking: data['parking'] as bool?,
        security: data['security'] as bool?,
      );

  static DataPlaceEventStruct? maybeFromMap(dynamic data) => data is Map
      ? DataPlaceEventStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'address': _address?.toMap(),
        'name': _name,
        'parking': _parking,
        'security': _security,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'address': serializeParam(
          _address,
          ParamType.DataStruct,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'parking': serializeParam(
          _parking,
          ParamType.bool,
        ),
        'security': serializeParam(
          _security,
          ParamType.bool,
        ),
      }.withoutNulls;

  static DataPlaceEventStruct fromSerializableMap(Map<String, dynamic> data) =>
      DataPlaceEventStruct(
        address: deserializeStructParam(
          data['address'],
          ParamType.DataStruct,
          false,
          structBuilder: DataAddressStruct.fromSerializableMap,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        parking: deserializeParam(
          data['parking'],
          ParamType.bool,
          false,
        ),
        security: deserializeParam(
          data['security'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'DataPlaceEventStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DataPlaceEventStruct &&
        address == other.address &&
        name == other.name &&
        parking == other.parking &&
        security == other.security;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([address, name, parking, security]);
}

DataPlaceEventStruct createDataPlaceEventStruct({
  DataAddressStruct? address,
  String? name,
  bool? parking,
  bool? security,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DataPlaceEventStruct(
      address: address ?? (clearUnsetFields ? DataAddressStruct() : null),
      name: name,
      parking: parking,
      security: security,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DataPlaceEventStruct? updateDataPlaceEventStruct(
  DataPlaceEventStruct? dataPlaceEvent, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    dataPlaceEvent
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDataPlaceEventStructData(
  Map<String, dynamic> firestoreData,
  DataPlaceEventStruct? dataPlaceEvent,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (dataPlaceEvent == null) {
    return;
  }
  if (dataPlaceEvent.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && dataPlaceEvent.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final dataPlaceEventData =
      getDataPlaceEventFirestoreData(dataPlaceEvent, forFieldValue);
  final nestedData =
      dataPlaceEventData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = dataPlaceEvent.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDataPlaceEventFirestoreData(
  DataPlaceEventStruct? dataPlaceEvent, [
  bool forFieldValue = false,
]) {
  if (dataPlaceEvent == null) {
    return {};
  }
  final firestoreData = mapToFirestore(dataPlaceEvent.toMap());

  // Handle nested data for "address" field.
  addDataAddressStructData(
    firestoreData,
    dataPlaceEvent.hasAddress() ? dataPlaceEvent.address : null,
    'address',
    forFieldValue,
  );

  // Add any Firestore field values
  mapToFirestore(dataPlaceEvent.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDataPlaceEventListFirestoreData(
  List<DataPlaceEventStruct>? dataPlaceEvents,
) =>
    dataPlaceEvents
        ?.map((e) => getDataPlaceEventFirestoreData(e, true))
        .toList() ??
    [];
