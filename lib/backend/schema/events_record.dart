import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EventsRecord extends FirestoreRecord {
  EventsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "dateCreated" field.
  DateTime? _dateCreated;
  DateTime? get dateCreated => _dateCreated;
  bool hasDateCreated() => _dateCreated != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "active" field.
  bool? _active;
  bool get active => _active ?? false;
  bool hasActive() => _active != null;

  // "statusDelete" field.
  bool? _statusDelete;
  bool get statusDelete => _statusDelete ?? false;
  bool hasStatusDelete() => _statusDelete != null;

  // "cover" field.
  String? _cover;
  String get cover => _cover ?? '';
  bool hasCover() => _cover != null;

  // "coverBlurHash" field.
  String? _coverBlurHash;
  String get coverBlurHash => _coverBlurHash ?? '';
  bool hasCoverBlurHash() => _coverBlurHash != null;

  // "dataEventPlanner" field.
  DataEventPlannerStruct? _dataEventPlanner;
  DataEventPlannerStruct get dataEventPlanner =>
      _dataEventPlanner ?? DataEventPlannerStruct();
  bool hasDataEventPlanner() => _dataEventPlanner != null;

  // "dataPlaceEvent" field.
  DataPlaceEventStruct? _dataPlaceEvent;
  DataPlaceEventStruct get dataPlaceEvent =>
      _dataPlaceEvent ?? DataPlaceEventStruct();
  bool hasDataPlaceEvent() => _dataPlaceEvent != null;

  // "images" field.
  List<String>? _images;
  List<String> get images => _images ?? const [];
  bool hasImages() => _images != null;

  // "imagesBlurHash" field.
  List<String>? _imagesBlurHash;
  List<String> get imagesBlurHash => _imagesBlurHash ?? const [];
  bool hasImagesBlurHash() => _imagesBlurHash != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "scheduleDescription" field.
  String? _scheduleDescription;
  String get scheduleDescription => _scheduleDescription ?? '';
  bool hasScheduleDescription() => _scheduleDescription != null;

  // "priceDescription" field.
  String? _priceDescription;
  String get priceDescription => _priceDescription ?? '';
  bool hasPriceDescription() => _priceDescription != null;

  // "agesMin" field.
  double? _agesMin;
  double get agesMin => _agesMin ?? 0.0;
  bool hasAgesMin() => _agesMin != null;

  // "order" field.
  int? _order;
  int get order => _order ?? 0;
  bool hasOrder() => _order != null;

  // "latLng" field.
  LatLng? _latLng;
  LatLng? get latLng => _latLng;
  bool hasLatLng() => _latLng != null;

  // "categorie" field.
  DocumentReference? _categorie;
  DocumentReference? get categorie => _categorie;
  bool hasCategorie() => _categorie != null;

  // "subcategories" field.
  List<DocumentReference>? _subcategories;
  List<DocumentReference> get subcategories => _subcategories ?? const [];
  bool hasSubcategories() => _subcategories != null;

  void _initializeFields() {
    _dateCreated = snapshotData['dateCreated'] as DateTime?;
    _name = snapshotData['name'] as String?;
    _description = snapshotData['description'] as String?;
    _active = snapshotData['active'] as bool?;
    _statusDelete = snapshotData['statusDelete'] as bool?;
    _cover = snapshotData['cover'] as String?;
    _coverBlurHash = snapshotData['coverBlurHash'] as String?;
    _dataEventPlanner = snapshotData['dataEventPlanner']
            is DataEventPlannerStruct
        ? snapshotData['dataEventPlanner']
        : DataEventPlannerStruct.maybeFromMap(snapshotData['dataEventPlanner']);
    _dataPlaceEvent = snapshotData['dataPlaceEvent'] is DataPlaceEventStruct
        ? snapshotData['dataPlaceEvent']
        : DataPlaceEventStruct.maybeFromMap(snapshotData['dataPlaceEvent']);
    _images = getDataList(snapshotData['images']);
    _imagesBlurHash = getDataList(snapshotData['imagesBlurHash']);
    _status = snapshotData['status'] as String?;
    _scheduleDescription = snapshotData['scheduleDescription'] as String?;
    _priceDescription = snapshotData['priceDescription'] as String?;
    _agesMin = castToType<double>(snapshotData['agesMin']);
    _order = castToType<int>(snapshotData['order']);
    _latLng = snapshotData['latLng'] as LatLng?;
    _categorie = snapshotData['categorie'] as DocumentReference?;
    _subcategories = getDataList(snapshotData['subcategories']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('events');

  static Stream<EventsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EventsRecord.fromSnapshot(s));

  static Future<EventsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EventsRecord.fromSnapshot(s));

  static EventsRecord fromSnapshot(DocumentSnapshot snapshot) => EventsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EventsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EventsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EventsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EventsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEventsRecordData({
  DateTime? dateCreated,
  String? name,
  String? description,
  bool? active,
  bool? statusDelete,
  String? cover,
  String? coverBlurHash,
  DataEventPlannerStruct? dataEventPlanner,
  DataPlaceEventStruct? dataPlaceEvent,
  String? status,
  String? scheduleDescription,
  String? priceDescription,
  double? agesMin,
  int? order,
  LatLng? latLng,
  DocumentReference? categorie,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'dateCreated': dateCreated,
      'name': name,
      'description': description,
      'active': active,
      'statusDelete': statusDelete,
      'cover': cover,
      'coverBlurHash': coverBlurHash,
      'dataEventPlanner': DataEventPlannerStruct().toMap(),
      'dataPlaceEvent': DataPlaceEventStruct().toMap(),
      'status': status,
      'scheduleDescription': scheduleDescription,
      'priceDescription': priceDescription,
      'agesMin': agesMin,
      'order': order,
      'latLng': latLng,
      'categorie': categorie,
    }.withoutNulls,
  );

  // Handle nested data for "dataEventPlanner" field.
  addDataEventPlannerStructData(
      firestoreData, dataEventPlanner, 'dataEventPlanner');

  // Handle nested data for "dataPlaceEvent" field.
  addDataPlaceEventStructData(firestoreData, dataPlaceEvent, 'dataPlaceEvent');

  return firestoreData;
}

class EventsRecordDocumentEquality implements Equality<EventsRecord> {
  const EventsRecordDocumentEquality();

  @override
  bool equals(EventsRecord? e1, EventsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.dateCreated == e2?.dateCreated &&
        e1?.name == e2?.name &&
        e1?.description == e2?.description &&
        e1?.active == e2?.active &&
        e1?.statusDelete == e2?.statusDelete &&
        e1?.cover == e2?.cover &&
        e1?.coverBlurHash == e2?.coverBlurHash &&
        e1?.dataEventPlanner == e2?.dataEventPlanner &&
        e1?.dataPlaceEvent == e2?.dataPlaceEvent &&
        listEquality.equals(e1?.images, e2?.images) &&
        listEquality.equals(e1?.imagesBlurHash, e2?.imagesBlurHash) &&
        e1?.status == e2?.status &&
        e1?.scheduleDescription == e2?.scheduleDescription &&
        e1?.priceDescription == e2?.priceDescription &&
        e1?.agesMin == e2?.agesMin &&
        e1?.order == e2?.order &&
        e1?.latLng == e2?.latLng &&
        e1?.categorie == e2?.categorie &&
        listEquality.equals(e1?.subcategories, e2?.subcategories);
  }

  @override
  int hash(EventsRecord? e) => const ListEquality().hash([
        e?.dateCreated,
        e?.name,
        e?.description,
        e?.active,
        e?.statusDelete,
        e?.cover,
        e?.coverBlurHash,
        e?.dataEventPlanner,
        e?.dataPlaceEvent,
        e?.images,
        e?.imagesBlurHash,
        e?.status,
        e?.scheduleDescription,
        e?.priceDescription,
        e?.agesMin,
        e?.order,
        e?.latLng,
        e?.categorie,
        e?.subcategories
      ]);

  @override
  bool isValidKey(Object? o) => o is EventsRecord;
}
