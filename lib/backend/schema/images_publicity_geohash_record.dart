import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ImagesPublicityGeohashRecord extends FirestoreRecord {
  ImagesPublicityGeohashRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "refImagePublicityBase" field.
  DocumentReference? _refImagePublicityBase;
  DocumentReference? get refImagePublicityBase => _refImagePublicityBase;
  bool hasRefImagePublicityBase() => _refImagePublicityBase != null;

  // "geopoint" field.
  LatLng? _geopoint;
  LatLng? get geopoint => _geopoint;
  bool hasGeopoint() => _geopoint != null;

  // "geohash" field.
  String? _geohash;
  String get geohash => _geohash ?? '';
  bool hasGeohash() => _geohash != null;

  // "isActive" field.
  bool? _isActive;
  bool get isActive => _isActive ?? false;
  bool hasIsActive() => _isActive != null;

  void _initializeFields() {
    _refImagePublicityBase =
        snapshotData['refImagePublicityBase'] as DocumentReference?;
    _geopoint = snapshotData['geopoint'] as LatLng?;
    _geohash = snapshotData['geohash'] as String?;
    _isActive = snapshotData['isActive'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('imagesPublicityGeohash');

  static Stream<ImagesPublicityGeohashRecord> getDocument(
          DocumentReference ref) =>
      ref.snapshots().map((s) => ImagesPublicityGeohashRecord.fromSnapshot(s));

  static Future<ImagesPublicityGeohashRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => ImagesPublicityGeohashRecord.fromSnapshot(s));

  static ImagesPublicityGeohashRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ImagesPublicityGeohashRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ImagesPublicityGeohashRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ImagesPublicityGeohashRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ImagesPublicityGeohashRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ImagesPublicityGeohashRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createImagesPublicityGeohashRecordData({
  DocumentReference? refImagePublicityBase,
  LatLng? geopoint,
  String? geohash,
  bool? isActive,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'refImagePublicityBase': refImagePublicityBase,
      'geopoint': geopoint,
      'geohash': geohash,
      'isActive': isActive,
    }.withoutNulls,
  );

  return firestoreData;
}

class ImagesPublicityGeohashRecordDocumentEquality
    implements Equality<ImagesPublicityGeohashRecord> {
  const ImagesPublicityGeohashRecordDocumentEquality();

  @override
  bool equals(
      ImagesPublicityGeohashRecord? e1, ImagesPublicityGeohashRecord? e2) {
    return e1?.refImagePublicityBase == e2?.refImagePublicityBase &&
        e1?.geopoint == e2?.geopoint &&
        e1?.geohash == e2?.geohash &&
        e1?.isActive == e2?.isActive;
  }

  @override
  int hash(ImagesPublicityGeohashRecord? e) => const ListEquality()
      .hash([e?.refImagePublicityBase, e?.geopoint, e?.geohash, e?.isActive]);

  @override
  bool isValidKey(Object? o) => o is ImagesPublicityGeohashRecord;
}
