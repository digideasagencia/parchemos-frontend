import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class VersionControlRecord extends FirestoreRecord {
  VersionControlRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "dateUpdate" field.
  DateTime? _dateUpdate;
  DateTime? get dateUpdate => _dateUpdate;
  bool hasDateUpdate() => _dateUpdate != null;

  // "version" field.
  String? _version;
  String get version => _version ?? '';
  bool hasVersion() => _version != null;

  // "numberBuild" field.
  int? _numberBuild;
  int get numberBuild => _numberBuild ?? 0;
  bool hasNumberBuild() => _numberBuild != null;

  // "updateBy" field.
  String? _updateBy;
  String get updateBy => _updateBy ?? '';
  bool hasUpdateBy() => _updateBy != null;

  void _initializeFields() {
    _dateUpdate = snapshotData['dateUpdate'] as DateTime?;
    _version = snapshotData['version'] as String?;
    _numberBuild = castToType<int>(snapshotData['numberBuild']);
    _updateBy = snapshotData['updateBy'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('versionControl');

  static Stream<VersionControlRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => VersionControlRecord.fromSnapshot(s));

  static Future<VersionControlRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => VersionControlRecord.fromSnapshot(s));

  static VersionControlRecord fromSnapshot(DocumentSnapshot snapshot) =>
      VersionControlRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static VersionControlRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      VersionControlRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'VersionControlRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is VersionControlRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createVersionControlRecordData({
  DateTime? dateUpdate,
  String? version,
  int? numberBuild,
  String? updateBy,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'dateUpdate': dateUpdate,
      'version': version,
      'numberBuild': numberBuild,
      'updateBy': updateBy,
    }.withoutNulls,
  );

  return firestoreData;
}

class VersionControlRecordDocumentEquality
    implements Equality<VersionControlRecord> {
  const VersionControlRecordDocumentEquality();

  @override
  bool equals(VersionControlRecord? e1, VersionControlRecord? e2) {
    return e1?.dateUpdate == e2?.dateUpdate &&
        e1?.version == e2?.version &&
        e1?.numberBuild == e2?.numberBuild &&
        e1?.updateBy == e2?.updateBy;
  }

  @override
  int hash(VersionControlRecord? e) => const ListEquality()
      .hash([e?.dateUpdate, e?.version, e?.numberBuild, e?.updateBy]);

  @override
  bool isValidKey(Object? o) => o is VersionControlRecord;
}
