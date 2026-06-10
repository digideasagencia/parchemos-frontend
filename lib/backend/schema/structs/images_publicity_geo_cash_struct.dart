// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ImagesPublicityGeoCashStruct extends FFFirebaseStruct {
  ImagesPublicityGeoCashStruct({
    DocumentReference? refImagePublicityCase,
    LatLng? geopoint,
    String? geohash,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _refImagePublicityCase = refImagePublicityCase,
        _geopoint = geopoint,
        _geohash = geohash,
        super(firestoreUtilData);

  // "refImagePublicityCase" field.
  DocumentReference? _refImagePublicityCase;
  DocumentReference? get refImagePublicityCase => _refImagePublicityCase;
  set refImagePublicityCase(DocumentReference? val) =>
      _refImagePublicityCase = val;

  bool hasRefImagePublicityCase() => _refImagePublicityCase != null;

  // "geopoint" field.
  LatLng? _geopoint;
  LatLng? get geopoint => _geopoint;
  set geopoint(LatLng? val) => _geopoint = val;

  bool hasGeopoint() => _geopoint != null;

  // "geohash" field.
  String? _geohash;
  String get geohash => _geohash ?? '';
  set geohash(String? val) => _geohash = val;

  bool hasGeohash() => _geohash != null;

  static ImagesPublicityGeoCashStruct fromMap(Map<String, dynamic> data) =>
      ImagesPublicityGeoCashStruct(
        refImagePublicityCase:
            data['refImagePublicityCase'] as DocumentReference?,
        geopoint: data['geopoint'] as LatLng?,
        geohash: data['geohash'] as String?,
      );

  static ImagesPublicityGeoCashStruct? maybeFromMap(dynamic data) => data is Map
      ? ImagesPublicityGeoCashStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'refImagePublicityCase': _refImagePublicityCase,
        'geopoint': _geopoint,
        'geohash': _geohash,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'refImagePublicityCase': serializeParam(
          _refImagePublicityCase,
          ParamType.DocumentReference,
        ),
        'geopoint': serializeParam(
          _geopoint,
          ParamType.LatLng,
        ),
        'geohash': serializeParam(
          _geohash,
          ParamType.String,
        ),
      }.withoutNulls;

  static ImagesPublicityGeoCashStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      ImagesPublicityGeoCashStruct(
        refImagePublicityCase: deserializeParam(
          data['refImagePublicityCase'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['imagesPublicity'],
        ),
        geopoint: deserializeParam(
          data['geopoint'],
          ParamType.LatLng,
          false,
        ),
        geohash: deserializeParam(
          data['geohash'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ImagesPublicityGeoCashStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ImagesPublicityGeoCashStruct &&
        refImagePublicityCase == other.refImagePublicityCase &&
        geopoint == other.geopoint &&
        geohash == other.geohash;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([refImagePublicityCase, geopoint, geohash]);
}

ImagesPublicityGeoCashStruct createImagesPublicityGeoCashStruct({
  DocumentReference? refImagePublicityCase,
  LatLng? geopoint,
  String? geohash,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ImagesPublicityGeoCashStruct(
      refImagePublicityCase: refImagePublicityCase,
      geopoint: geopoint,
      geohash: geohash,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ImagesPublicityGeoCashStruct? updateImagesPublicityGeoCashStruct(
  ImagesPublicityGeoCashStruct? imagesPublicityGeoCash, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    imagesPublicityGeoCash
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addImagesPublicityGeoCashStructData(
  Map<String, dynamic> firestoreData,
  ImagesPublicityGeoCashStruct? imagesPublicityGeoCash,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (imagesPublicityGeoCash == null) {
    return;
  }
  if (imagesPublicityGeoCash.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue &&
      imagesPublicityGeoCash.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final imagesPublicityGeoCashData = getImagesPublicityGeoCashFirestoreData(
      imagesPublicityGeoCash, forFieldValue);
  final nestedData =
      imagesPublicityGeoCashData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      imagesPublicityGeoCash.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getImagesPublicityGeoCashFirestoreData(
  ImagesPublicityGeoCashStruct? imagesPublicityGeoCash, [
  bool forFieldValue = false,
]) {
  if (imagesPublicityGeoCash == null) {
    return {};
  }
  final firestoreData = mapToFirestore(imagesPublicityGeoCash.toMap());

  // Add any Firestore field values
  mapToFirestore(imagesPublicityGeoCash.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getImagesPublicityGeoCashListFirestoreData(
  List<ImagesPublicityGeoCashStruct>? imagesPublicityGeoCashs,
) =>
    imagesPublicityGeoCashs
        ?.map((e) => getImagesPublicityGeoCashFirestoreData(e, true))
        .toList() ??
    [];
