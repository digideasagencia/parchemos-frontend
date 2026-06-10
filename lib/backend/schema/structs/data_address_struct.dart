// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DataAddressStruct extends FFFirebaseStruct {
  DataAddressStruct({
    String? name,
    String? fullAddress,
    String? city,
    String? state,
    String? country,
    String? codeCountry,
    String? zipcode,
    LatLng? latLng,
    String? pointReference,
    String? geohash,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        _fullAddress = fullAddress,
        _city = city,
        _state = state,
        _country = country,
        _codeCountry = codeCountry,
        _zipcode = zipcode,
        _latLng = latLng,
        _pointReference = pointReference,
        _geohash = geohash,
        super(firestoreUtilData);

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "fullAddress" field.
  String? _fullAddress;
  String get fullAddress => _fullAddress ?? '';
  set fullAddress(String? val) => _fullAddress = val;

  bool hasFullAddress() => _fullAddress != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  set city(String? val) => _city = val;

  bool hasCity() => _city != null;

  // "state" field.
  String? _state;
  String get state => _state ?? '';
  set state(String? val) => _state = val;

  bool hasState() => _state != null;

  // "country" field.
  String? _country;
  String get country => _country ?? '';
  set country(String? val) => _country = val;

  bool hasCountry() => _country != null;

  // "codeCountry" field.
  String? _codeCountry;
  String get codeCountry => _codeCountry ?? '';
  set codeCountry(String? val) => _codeCountry = val;

  bool hasCodeCountry() => _codeCountry != null;

  // "zipcode" field.
  String? _zipcode;
  String get zipcode => _zipcode ?? '';
  set zipcode(String? val) => _zipcode = val;

  bool hasZipcode() => _zipcode != null;

  // "latLng" field.
  LatLng? _latLng;
  LatLng? get latLng => _latLng;
  set latLng(LatLng? val) => _latLng = val;

  bool hasLatLng() => _latLng != null;

  // "pointReference" field.
  String? _pointReference;
  String get pointReference => _pointReference ?? '';
  set pointReference(String? val) => _pointReference = val;

  bool hasPointReference() => _pointReference != null;

  // "geohash" field.
  String? _geohash;
  String get geohash => _geohash ?? '';
  set geohash(String? val) => _geohash = val;

  bool hasGeohash() => _geohash != null;

  static DataAddressStruct fromMap(Map<String, dynamic> data) =>
      DataAddressStruct(
        name: data['name'] as String?,
        fullAddress: data['fullAddress'] as String?,
        city: data['city'] as String?,
        state: data['state'] as String?,
        country: data['country'] as String?,
        codeCountry: data['codeCountry'] as String?,
        zipcode: data['zipcode'] as String?,
        latLng: data['latLng'] as LatLng?,
        pointReference: data['pointReference'] as String?,
        geohash: data['geohash'] as String?,
      );

  static DataAddressStruct? maybeFromMap(dynamic data) => data is Map
      ? DataAddressStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'fullAddress': _fullAddress,
        'city': _city,
        'state': _state,
        'country': _country,
        'codeCountry': _codeCountry,
        'zipcode': _zipcode,
        'latLng': _latLng,
        'pointReference': _pointReference,
        'geohash': _geohash,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'fullAddress': serializeParam(
          _fullAddress,
          ParamType.String,
        ),
        'city': serializeParam(
          _city,
          ParamType.String,
        ),
        'state': serializeParam(
          _state,
          ParamType.String,
        ),
        'country': serializeParam(
          _country,
          ParamType.String,
        ),
        'codeCountry': serializeParam(
          _codeCountry,
          ParamType.String,
        ),
        'zipcode': serializeParam(
          _zipcode,
          ParamType.String,
        ),
        'latLng': serializeParam(
          _latLng,
          ParamType.LatLng,
        ),
        'pointReference': serializeParam(
          _pointReference,
          ParamType.String,
        ),
        'geohash': serializeParam(
          _geohash,
          ParamType.String,
        ),
      }.withoutNulls;

  static DataAddressStruct fromSerializableMap(Map<String, dynamic> data) =>
      DataAddressStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        fullAddress: deserializeParam(
          data['fullAddress'],
          ParamType.String,
          false,
        ),
        city: deserializeParam(
          data['city'],
          ParamType.String,
          false,
        ),
        state: deserializeParam(
          data['state'],
          ParamType.String,
          false,
        ),
        country: deserializeParam(
          data['country'],
          ParamType.String,
          false,
        ),
        codeCountry: deserializeParam(
          data['codeCountry'],
          ParamType.String,
          false,
        ),
        zipcode: deserializeParam(
          data['zipcode'],
          ParamType.String,
          false,
        ),
        latLng: deserializeParam(
          data['latLng'],
          ParamType.LatLng,
          false,
        ),
        pointReference: deserializeParam(
          data['pointReference'],
          ParamType.String,
          false,
        ),
        geohash: deserializeParam(
          data['geohash'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'DataAddressStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DataAddressStruct &&
        name == other.name &&
        fullAddress == other.fullAddress &&
        city == other.city &&
        state == other.state &&
        country == other.country &&
        codeCountry == other.codeCountry &&
        zipcode == other.zipcode &&
        latLng == other.latLng &&
        pointReference == other.pointReference &&
        geohash == other.geohash;
  }

  @override
  int get hashCode => const ListEquality().hash([
        name,
        fullAddress,
        city,
        state,
        country,
        codeCountry,
        zipcode,
        latLng,
        pointReference,
        geohash
      ]);
}

DataAddressStruct createDataAddressStruct({
  String? name,
  String? fullAddress,
  String? city,
  String? state,
  String? country,
  String? codeCountry,
  String? zipcode,
  LatLng? latLng,
  String? pointReference,
  String? geohash,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DataAddressStruct(
      name: name,
      fullAddress: fullAddress,
      city: city,
      state: state,
      country: country,
      codeCountry: codeCountry,
      zipcode: zipcode,
      latLng: latLng,
      pointReference: pointReference,
      geohash: geohash,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DataAddressStruct? updateDataAddressStruct(
  DataAddressStruct? dataAddress, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    dataAddress
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDataAddressStructData(
  Map<String, dynamic> firestoreData,
  DataAddressStruct? dataAddress,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (dataAddress == null) {
    return;
  }
  if (dataAddress.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && dataAddress.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final dataAddressData =
      getDataAddressFirestoreData(dataAddress, forFieldValue);
  final nestedData =
      dataAddressData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = dataAddress.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDataAddressFirestoreData(
  DataAddressStruct? dataAddress, [
  bool forFieldValue = false,
]) {
  if (dataAddress == null) {
    return {};
  }
  final firestoreData = mapToFirestore(dataAddress.toMap());

  // Add any Firestore field values
  mapToFirestore(dataAddress.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDataAddressListFirestoreData(
  List<DataAddressStruct>? dataAddresss,
) =>
    dataAddresss?.map((e) => getDataAddressFirestoreData(e, true)).toList() ??
    [];
