// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class GeopointStruct extends FFFirebaseStruct {
  GeopointStruct({
    String? lat,
    String? long,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _lat = lat,
        _long = long,
        super(firestoreUtilData);

  // "lat" field.
  String? _lat;
  String get lat => _lat ?? '';
  set lat(String? val) => _lat = val;

  bool hasLat() => _lat != null;

  // "long" field.
  String? _long;
  String get long => _long ?? '';
  set long(String? val) => _long = val;

  bool hasLong() => _long != null;

  static GeopointStruct fromMap(Map<String, dynamic> data) => GeopointStruct(
        lat: data['lat'] as String?,
        long: data['long'] as String?,
      );

  static GeopointStruct? maybeFromMap(dynamic data) =>
      data is Map ? GeopointStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'lat': _lat,
        'long': _long,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'lat': serializeParam(
          _lat,
          ParamType.String,
        ),
        'long': serializeParam(
          _long,
          ParamType.String,
        ),
      }.withoutNulls;

  static GeopointStruct fromSerializableMap(Map<String, dynamic> data) =>
      GeopointStruct(
        lat: deserializeParam(
          data['lat'],
          ParamType.String,
          false,
        ),
        long: deserializeParam(
          data['long'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'GeopointStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is GeopointStruct && lat == other.lat && long == other.long;
  }

  @override
  int get hashCode => const ListEquality().hash([lat, long]);
}

GeopointStruct createGeopointStruct({
  String? lat,
  String? long,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    GeopointStruct(
      lat: lat,
      long: long,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

GeopointStruct? updateGeopointStruct(
  GeopointStruct? geopoint, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    geopoint
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addGeopointStructData(
  Map<String, dynamic> firestoreData,
  GeopointStruct? geopoint,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (geopoint == null) {
    return;
  }
  if (geopoint.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && geopoint.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final geopointData = getGeopointFirestoreData(geopoint, forFieldValue);
  final nestedData = geopointData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = geopoint.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getGeopointFirestoreData(
  GeopointStruct? geopoint, [
  bool forFieldValue = false,
]) {
  if (geopoint == null) {
    return {};
  }
  final firestoreData = mapToFirestore(geopoint.toMap());

  // Add any Firestore field values
  mapToFirestore(geopoint.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getGeopointListFirestoreData(
  List<GeopointStruct>? geopoints,
) =>
    geopoints?.map((e) => getGeopointFirestoreData(e, true)).toList() ?? [];
