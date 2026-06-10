import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ImagesPublicityRecord extends FirestoreRecord {
  ImagesPublicityRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "dateCreated" field.
  DateTime? _dateCreated;
  DateTime? get dateCreated => _dateCreated;
  bool hasDateCreated() => _dateCreated != null;

  // "active" field.
  bool? _active;
  bool get active => _active ?? false;
  bool hasActive() => _active != null;

  // "url" field.
  String? _url;
  String get url => _url ?? '';
  bool hasUrl() => _url != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  // "priorityNumber" field.
  int? _priorityNumber;
  int get priorityNumber => _priorityNumber ?? 0;
  bool hasPriorityNumber() => _priorityNumber != null;

  // "bluerHashImage" field.
  String? _bluerHashImage;
  String get bluerHashImage => _bluerHashImage ?? '';
  bool hasBluerHashImage() => _bluerHashImage != null;

  // "dateStart" field.
  DateTime? _dateStart;
  DateTime? get dateStart => _dateStart;
  bool hasDateStart() => _dateStart != null;

  // "store" field.
  String? _store;
  String get store => _store ?? '';
  bool hasStore() => _store != null;

  // "nameContact" field.
  String? _nameContact;
  String get nameContact => _nameContact ?? '';
  bool hasNameContact() => _nameContact != null;

  // "phoneContact" field.
  String? _phoneContact;
  String get phoneContact => _phoneContact ?? '';
  bool hasPhoneContact() => _phoneContact != null;

  // "clicks" field.
  int? _clicks;
  int get clicks => _clicks ?? 0;
  bool hasClicks() => _clicks != null;

  // "dateExpired" field.
  DateTime? _dateExpired;
  DateTime? get dateExpired => _dateExpired;
  bool hasDateExpired() => _dateExpired != null;

  // "locations" field.
  List<DataAddressStruct>? _locations;
  List<DataAddressStruct> get locations => _locations ?? const [];
  bool hasLocations() => _locations != null;

  void _initializeFields() {
    _dateCreated = snapshotData['dateCreated'] as DateTime?;
    _active = snapshotData['active'] as bool?;
    _url = snapshotData['url'] as String?;
    _image = snapshotData['image'] as String?;
    _priorityNumber = castToType<int>(snapshotData['priorityNumber']);
    _bluerHashImage = snapshotData['bluerHashImage'] as String?;
    _dateStart = snapshotData['dateStart'] as DateTime?;
    _store = snapshotData['store'] as String?;
    _nameContact = snapshotData['nameContact'] as String?;
    _phoneContact = snapshotData['phoneContact'] as String?;
    _clicks = castToType<int>(snapshotData['clicks']);
    _dateExpired = snapshotData['dateExpired'] as DateTime?;
    _locations = getStructList(
      snapshotData['locations'],
      DataAddressStruct.fromMap,
    );
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('imagesPublicity');

  static Stream<ImagesPublicityRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ImagesPublicityRecord.fromSnapshot(s));

  static Future<ImagesPublicityRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ImagesPublicityRecord.fromSnapshot(s));

  static ImagesPublicityRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ImagesPublicityRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ImagesPublicityRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ImagesPublicityRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ImagesPublicityRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ImagesPublicityRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createImagesPublicityRecordData({
  DateTime? dateCreated,
  bool? active,
  String? url,
  String? image,
  int? priorityNumber,
  String? bluerHashImage,
  DateTime? dateStart,
  String? store,
  String? nameContact,
  String? phoneContact,
  int? clicks,
  DateTime? dateExpired,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'dateCreated': dateCreated,
      'active': active,
      'url': url,
      'image': image,
      'priorityNumber': priorityNumber,
      'bluerHashImage': bluerHashImage,
      'dateStart': dateStart,
      'store': store,
      'nameContact': nameContact,
      'phoneContact': phoneContact,
      'clicks': clicks,
      'dateExpired': dateExpired,
    }.withoutNulls,
  );

  return firestoreData;
}

class ImagesPublicityRecordDocumentEquality
    implements Equality<ImagesPublicityRecord> {
  const ImagesPublicityRecordDocumentEquality();

  @override
  bool equals(ImagesPublicityRecord? e1, ImagesPublicityRecord? e2) {
    const listEquality = ListEquality();
    return e1?.dateCreated == e2?.dateCreated &&
        e1?.active == e2?.active &&
        e1?.url == e2?.url &&
        e1?.image == e2?.image &&
        e1?.priorityNumber == e2?.priorityNumber &&
        e1?.bluerHashImage == e2?.bluerHashImage &&
        e1?.dateStart == e2?.dateStart &&
        e1?.store == e2?.store &&
        e1?.nameContact == e2?.nameContact &&
        e1?.phoneContact == e2?.phoneContact &&
        e1?.clicks == e2?.clicks &&
        e1?.dateExpired == e2?.dateExpired &&
        listEquality.equals(e1?.locations, e2?.locations);
  }

  @override
  int hash(ImagesPublicityRecord? e) => const ListEquality().hash([
        e?.dateCreated,
        e?.active,
        e?.url,
        e?.image,
        e?.priorityNumber,
        e?.bluerHashImage,
        e?.dateStart,
        e?.store,
        e?.nameContact,
        e?.phoneContact,
        e?.clicks,
        e?.dateExpired,
        e?.locations
      ]);

  @override
  bool isValidKey(Object? o) => o is ImagesPublicityRecord;
}
