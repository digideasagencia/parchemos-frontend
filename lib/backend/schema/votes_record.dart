import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class VotesRecord extends FirestoreRecord {
  VotesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "dateCreated" field.
  DateTime? _dateCreated;
  DateTime? get dateCreated => _dateCreated;
  bool hasDateCreated() => _dateCreated != null;

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "valoration" field.
  int? _valoration;
  int get valoration => _valoration ?? 0;
  bool hasValoration() => _valoration != null;

  // "codeTicket" field.
  int? _codeTicket;
  int get codeTicket => _codeTicket ?? 0;
  bool hasCodeTicket() => _codeTicket != null;

  // "comment" field.
  String? _comment;
  String get comment => _comment ?? '';
  bool hasComment() => _comment != null;

  // "refStore" field.
  DocumentReference? _refStore;
  DocumentReference? get refStore => _refStore;
  bool hasRefStore() => _refStore != null;

  // "refParticipant" field.
  DocumentReference? _refParticipant;
  DocumentReference? get refParticipant => _refParticipant;
  bool hasRefParticipant() => _refParticipant != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _dateCreated = snapshotData['dateCreated'] as DateTime?;
    _user = snapshotData['user'] as DocumentReference?;
    _valoration = castToType<int>(snapshotData['valoration']);
    _codeTicket = castToType<int>(snapshotData['codeTicket']);
    _comment = snapshotData['comment'] as String?;
    _refStore = snapshotData['refStore'] as DocumentReference?;
    _refParticipant = snapshotData['refParticipant'] as DocumentReference?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('votes')
          : FirebaseFirestore.instance.collectionGroup('votes');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('votes').doc(id);

  static Stream<VotesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => VotesRecord.fromSnapshot(s));

  static Future<VotesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => VotesRecord.fromSnapshot(s));

  static VotesRecord fromSnapshot(DocumentSnapshot snapshot) => VotesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static VotesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      VotesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'VotesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is VotesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createVotesRecordData({
  DateTime? dateCreated,
  DocumentReference? user,
  int? valoration,
  int? codeTicket,
  String? comment,
  DocumentReference? refStore,
  DocumentReference? refParticipant,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'dateCreated': dateCreated,
      'user': user,
      'valoration': valoration,
      'codeTicket': codeTicket,
      'comment': comment,
      'refStore': refStore,
      'refParticipant': refParticipant,
    }.withoutNulls,
  );

  return firestoreData;
}

class VotesRecordDocumentEquality implements Equality<VotesRecord> {
  const VotesRecordDocumentEquality();

  @override
  bool equals(VotesRecord? e1, VotesRecord? e2) {
    return e1?.dateCreated == e2?.dateCreated &&
        e1?.user == e2?.user &&
        e1?.valoration == e2?.valoration &&
        e1?.codeTicket == e2?.codeTicket &&
        e1?.comment == e2?.comment &&
        e1?.refStore == e2?.refStore &&
        e1?.refParticipant == e2?.refParticipant;
  }

  @override
  int hash(VotesRecord? e) => const ListEquality().hash([
        e?.dateCreated,
        e?.user,
        e?.valoration,
        e?.codeTicket,
        e?.comment,
        e?.refStore,
        e?.refParticipant
      ]);

  @override
  bool isValidKey(Object? o) => o is VotesRecord;
}
