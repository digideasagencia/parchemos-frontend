import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ParticipantsRecord extends FirestoreRecord {
  ParticipantsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "refStore" field.
  DocumentReference? _refStore;
  DocumentReference? get refStore => _refStore;
  bool hasRefStore() => _refStore != null;

  // "startNumbers" field.
  int? _startNumbers;
  int get startNumbers => _startNumbers ?? 0;
  bool hasStartNumbers() => _startNumbers != null;

  // "endNumbers" field.
  int? _endNumbers;
  int get endNumbers => _endNumbers ?? 0;
  bool hasEndNumbers() => _endNumbers != null;

  // "numberAward" field.
  int? _numberAward;
  int get numberAward => _numberAward ?? 0;
  bool hasNumberAward() => _numberAward != null;

  // "dateInscription" field.
  DateTime? _dateInscription;
  DateTime? get dateInscription => _dateInscription;
  bool hasDateInscription() => _dateInscription != null;

  // "product" field.
  String? _product;
  String get product => _product ?? '';
  bool hasProduct() => _product != null;

  // "productBlurhash" field.
  String? _productBlurhash;
  String get productBlurhash => _productBlurhash ?? '';
  bool hasProductBlurhash() => _productBlurhash != null;

  // "usersAwardWinners" field.
  List<DocumentReference>? _usersAwardWinners;
  List<DocumentReference> get usersAwardWinners =>
      _usersAwardWinners ?? const [];
  bool hasUsersAwardWinners() => _usersAwardWinners != null;

  // "logoStore" field.
  String? _logoStore;
  String get logoStore => _logoStore ?? '';
  bool hasLogoStore() => _logoStore != null;

  // "logoBlurhash" field.
  String? _logoBlurhash;
  String get logoBlurhash => _logoBlurhash ?? '';
  bool hasLogoBlurhash() => _logoBlurhash != null;

  // "totalVotes" field.
  int? _totalVotes;
  int get totalVotes => _totalVotes ?? 0;
  bool hasTotalVotes() => _totalVotes != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _refStore = snapshotData['refStore'] as DocumentReference?;
    _startNumbers = castToType<int>(snapshotData['startNumbers']);
    _endNumbers = castToType<int>(snapshotData['endNumbers']);
    _numberAward = castToType<int>(snapshotData['numberAward']);
    _dateInscription = snapshotData['dateInscription'] as DateTime?;
    _product = snapshotData['product'] as String?;
    _productBlurhash = snapshotData['productBlurhash'] as String?;
    _usersAwardWinners = getDataList(snapshotData['usersAwardWinners']);
    _logoStore = snapshotData['logoStore'] as String?;
    _logoBlurhash = snapshotData['logoBlurhash'] as String?;
    _totalVotes = castToType<int>(snapshotData['totalVotes']);
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('participants')
          : FirebaseFirestore.instance.collectionGroup('participants');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('participants').doc(id);

  static Stream<ParticipantsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ParticipantsRecord.fromSnapshot(s));

  static Future<ParticipantsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ParticipantsRecord.fromSnapshot(s));

  static ParticipantsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ParticipantsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ParticipantsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ParticipantsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ParticipantsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ParticipantsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createParticipantsRecordData({
  String? name,
  DocumentReference? refStore,
  int? startNumbers,
  int? endNumbers,
  int? numberAward,
  DateTime? dateInscription,
  String? product,
  String? productBlurhash,
  String? logoStore,
  String? logoBlurhash,
  int? totalVotes,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'refStore': refStore,
      'startNumbers': startNumbers,
      'endNumbers': endNumbers,
      'numberAward': numberAward,
      'dateInscription': dateInscription,
      'product': product,
      'productBlurhash': productBlurhash,
      'logoStore': logoStore,
      'logoBlurhash': logoBlurhash,
      'totalVotes': totalVotes,
    }.withoutNulls,
  );

  return firestoreData;
}

class ParticipantsRecordDocumentEquality
    implements Equality<ParticipantsRecord> {
  const ParticipantsRecordDocumentEquality();

  @override
  bool equals(ParticipantsRecord? e1, ParticipantsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.name == e2?.name &&
        e1?.refStore == e2?.refStore &&
        e1?.startNumbers == e2?.startNumbers &&
        e1?.endNumbers == e2?.endNumbers &&
        e1?.numberAward == e2?.numberAward &&
        e1?.dateInscription == e2?.dateInscription &&
        e1?.product == e2?.product &&
        e1?.productBlurhash == e2?.productBlurhash &&
        listEquality.equals(e1?.usersAwardWinners, e2?.usersAwardWinners) &&
        e1?.logoStore == e2?.logoStore &&
        e1?.logoBlurhash == e2?.logoBlurhash &&
        e1?.totalVotes == e2?.totalVotes;
  }

  @override
  int hash(ParticipantsRecord? e) => const ListEquality().hash([
        e?.name,
        e?.refStore,
        e?.startNumbers,
        e?.endNumbers,
        e?.numberAward,
        e?.dateInscription,
        e?.product,
        e?.productBlurhash,
        e?.usersAwardWinners,
        e?.logoStore,
        e?.logoBlurhash,
        e?.totalVotes
      ]);

  @override
  bool isValidKey(Object? o) => o is ParticipantsRecord;
}
