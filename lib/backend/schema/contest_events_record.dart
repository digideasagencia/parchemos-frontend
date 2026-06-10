import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ContestEventsRecord extends FirestoreRecord {
  ContestEventsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "geopoint" field.
  LatLng? _geopoint;
  LatLng? get geopoint => _geopoint;
  bool hasGeopoint() => _geopoint != null;

  // "geohash" field.
  String? _geohash;
  String get geohash => _geohash ?? '';
  bool hasGeohash() => _geohash != null;

  // "dateStart" field.
  DateTime? _dateStart;
  DateTime? get dateStart => _dateStart;
  bool hasDateStart() => _dateStart != null;

  // "dateEnd" field.
  DateTime? _dateEnd;
  DateTime? get dateEnd => _dateEnd;
  bool hasDateEnd() => _dateEnd != null;

  // "coverImage" field.
  String? _coverImage;
  String get coverImage => _coverImage ?? '';
  bool hasCoverImage() => _coverImage != null;

  // "coverBlurhash" field.
  String? _coverBlurhash;
  String get coverBlurhash => _coverBlurhash ?? '';
  bool hasCoverBlurhash() => _coverBlurhash != null;

  // "bannerHome" field.
  String? _bannerHome;
  String get bannerHome => _bannerHome ?? '';
  bool hasBannerHome() => _bannerHome != null;

  // "bannerBlurhash" field.
  String? _bannerBlurhash;
  String get bannerBlurhash => _bannerBlurhash ?? '';
  bool hasBannerBlurhash() => _bannerBlurhash != null;

  // "ratioKM" field.
  int? _ratioKM;
  int get ratioKM => _ratioKM ?? 0;
  bool hasRatioKM() => _ratioKM != null;

  // "dateCreated" field.
  DateTime? _dateCreated;
  DateTime? get dateCreated => _dateCreated;
  bool hasDateCreated() => _dateCreated != null;

  // "createdBy" field.
  DocumentReference? _createdBy;
  DocumentReference? get createdBy => _createdBy;
  bool hasCreatedBy() => _createdBy != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "storesWinners" field.
  List<DocumentReference>? _storesWinners;
  List<DocumentReference> get storesWinners => _storesWinners ?? const [];
  bool hasStoresWinners() => _storesWinners != null;

  // "requestCode" field.
  bool? _requestCode;
  bool get requestCode => _requestCode ?? false;
  bool hasRequestCode() => _requestCode != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _description = snapshotData['description'] as String?;
    _geopoint = snapshotData['geopoint'] as LatLng?;
    _geohash = snapshotData['geohash'] as String?;
    _dateStart = snapshotData['dateStart'] as DateTime?;
    _dateEnd = snapshotData['dateEnd'] as DateTime?;
    _coverImage = snapshotData['coverImage'] as String?;
    _coverBlurhash = snapshotData['coverBlurhash'] as String?;
    _bannerHome = snapshotData['bannerHome'] as String?;
    _bannerBlurhash = snapshotData['bannerBlurhash'] as String?;
    _ratioKM = castToType<int>(snapshotData['ratioKM']);
    _dateCreated = snapshotData['dateCreated'] as DateTime?;
    _createdBy = snapshotData['createdBy'] as DocumentReference?;
    _status = snapshotData['status'] as String?;
    _storesWinners = getDataList(snapshotData['storesWinners']);
    _requestCode = snapshotData['requestCode'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('contestEvents');

  static Stream<ContestEventsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ContestEventsRecord.fromSnapshot(s));

  static Future<ContestEventsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ContestEventsRecord.fromSnapshot(s));

  static ContestEventsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ContestEventsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ContestEventsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ContestEventsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ContestEventsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ContestEventsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createContestEventsRecordData({
  String? name,
  String? description,
  LatLng? geopoint,
  String? geohash,
  DateTime? dateStart,
  DateTime? dateEnd,
  String? coverImage,
  String? coverBlurhash,
  String? bannerHome,
  String? bannerBlurhash,
  int? ratioKM,
  DateTime? dateCreated,
  DocumentReference? createdBy,
  String? status,
  bool? requestCode,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'description': description,
      'geopoint': geopoint,
      'geohash': geohash,
      'dateStart': dateStart,
      'dateEnd': dateEnd,
      'coverImage': coverImage,
      'coverBlurhash': coverBlurhash,
      'bannerHome': bannerHome,
      'bannerBlurhash': bannerBlurhash,
      'ratioKM': ratioKM,
      'dateCreated': dateCreated,
      'createdBy': createdBy,
      'status': status,
      'requestCode': requestCode,
    }.withoutNulls,
  );

  return firestoreData;
}

class ContestEventsRecordDocumentEquality
    implements Equality<ContestEventsRecord> {
  const ContestEventsRecordDocumentEquality();

  @override
  bool equals(ContestEventsRecord? e1, ContestEventsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.name == e2?.name &&
        e1?.description == e2?.description &&
        e1?.geopoint == e2?.geopoint &&
        e1?.geohash == e2?.geohash &&
        e1?.dateStart == e2?.dateStart &&
        e1?.dateEnd == e2?.dateEnd &&
        e1?.coverImage == e2?.coverImage &&
        e1?.coverBlurhash == e2?.coverBlurhash &&
        e1?.bannerHome == e2?.bannerHome &&
        e1?.bannerBlurhash == e2?.bannerBlurhash &&
        e1?.ratioKM == e2?.ratioKM &&
        e1?.dateCreated == e2?.dateCreated &&
        e1?.createdBy == e2?.createdBy &&
        e1?.status == e2?.status &&
        listEquality.equals(e1?.storesWinners, e2?.storesWinners) &&
        e1?.requestCode == e2?.requestCode;
  }

  @override
  int hash(ContestEventsRecord? e) => const ListEquality().hash([
        e?.name,
        e?.description,
        e?.geopoint,
        e?.geohash,
        e?.dateStart,
        e?.dateEnd,
        e?.coverImage,
        e?.coverBlurhash,
        e?.bannerHome,
        e?.bannerBlurhash,
        e?.ratioKM,
        e?.dateCreated,
        e?.createdBy,
        e?.status,
        e?.storesWinners,
        e?.requestCode
      ]);

  @override
  bool isValidKey(Object? o) => o is ContestEventsRecord;
}
