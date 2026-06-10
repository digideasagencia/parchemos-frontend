import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PreRegisterStoreRecord extends FirestoreRecord {
  PreRegisterStoreRecord._(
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

  // "address" field.
  DataAddressStruct? _address;
  DataAddressStruct get address => _address ?? DataAddressStruct();
  bool hasAddress() => _address != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "configurationStore" field.
  DataConfigurationStoreStruct? _configurationStore;
  DataConfigurationStoreStruct get configurationStore =>
      _configurationStore ?? DataConfigurationStoreStruct();
  bool hasConfigurationStore() => _configurationStore != null;

  // "typeStore" field.
  String? _typeStore;
  String get typeStore => _typeStore ?? '';
  bool hasTypeStore() => _typeStore != null;

  // "personContact" field.
  String? _personContact;
  String get personContact => _personContact ?? '';
  bool hasPersonContact() => _personContact != null;

  // "createdBy" field.
  DocumentReference? _createdBy;
  DocumentReference? get createdBy => _createdBy;
  bool hasCreatedBy() => _createdBy != null;

  // "phoneContact" field.
  String? _phoneContact;
  String get phoneContact => _phoneContact ?? '';
  bool hasPhoneContact() => _phoneContact != null;

  void _initializeFields() {
    _dateCreated = snapshotData['dateCreated'] as DateTime?;
    _name = snapshotData['name'] as String?;
    _address = snapshotData['address'] is DataAddressStruct
        ? snapshotData['address']
        : DataAddressStruct.maybeFromMap(snapshotData['address']);
    _description = snapshotData['description'] as String?;
    _configurationStore =
        snapshotData['configurationStore'] is DataConfigurationStoreStruct
            ? snapshotData['configurationStore']
            : DataConfigurationStoreStruct.maybeFromMap(
                snapshotData['configurationStore']);
    _typeStore = snapshotData['typeStore'] as String?;
    _personContact = snapshotData['personContact'] as String?;
    _createdBy = snapshotData['createdBy'] as DocumentReference?;
    _phoneContact = snapshotData['phoneContact'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('preRegisterStore');

  static Stream<PreRegisterStoreRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PreRegisterStoreRecord.fromSnapshot(s));

  static Future<PreRegisterStoreRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => PreRegisterStoreRecord.fromSnapshot(s));

  static PreRegisterStoreRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PreRegisterStoreRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PreRegisterStoreRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PreRegisterStoreRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PreRegisterStoreRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PreRegisterStoreRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPreRegisterStoreRecordData({
  DateTime? dateCreated,
  String? name,
  DataAddressStruct? address,
  String? description,
  DataConfigurationStoreStruct? configurationStore,
  String? typeStore,
  String? personContact,
  DocumentReference? createdBy,
  String? phoneContact,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'dateCreated': dateCreated,
      'name': name,
      'address': DataAddressStruct().toMap(),
      'description': description,
      'configurationStore': DataConfigurationStoreStruct().toMap(),
      'typeStore': typeStore,
      'personContact': personContact,
      'createdBy': createdBy,
      'phoneContact': phoneContact,
    }.withoutNulls,
  );

  // Handle nested data for "address" field.
  addDataAddressStructData(firestoreData, address, 'address');

  // Handle nested data for "configurationStore" field.
  addDataConfigurationStoreStructData(
      firestoreData, configurationStore, 'configurationStore');

  return firestoreData;
}

class PreRegisterStoreRecordDocumentEquality
    implements Equality<PreRegisterStoreRecord> {
  const PreRegisterStoreRecordDocumentEquality();

  @override
  bool equals(PreRegisterStoreRecord? e1, PreRegisterStoreRecord? e2) {
    return e1?.dateCreated == e2?.dateCreated &&
        e1?.name == e2?.name &&
        e1?.address == e2?.address &&
        e1?.description == e2?.description &&
        e1?.configurationStore == e2?.configurationStore &&
        e1?.typeStore == e2?.typeStore &&
        e1?.personContact == e2?.personContact &&
        e1?.createdBy == e2?.createdBy &&
        e1?.phoneContact == e2?.phoneContact;
  }

  @override
  int hash(PreRegisterStoreRecord? e) => const ListEquality().hash([
        e?.dateCreated,
        e?.name,
        e?.address,
        e?.description,
        e?.configurationStore,
        e?.typeStore,
        e?.personContact,
        e?.createdBy,
        e?.phoneContact
      ]);

  @override
  bool isValidKey(Object? o) => o is PreRegisterStoreRecord;
}
