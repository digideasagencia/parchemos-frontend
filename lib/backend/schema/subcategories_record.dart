import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SubcategoriesRecord extends FirestoreRecord {
  SubcategoriesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  // "parentCategorieId" field.
  String? _parentCategorieId;
  String get parentCategorieId => _parentCategorieId ?? '';
  bool hasParentCategorieId() => _parentCategorieId != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _image = snapshotData['image'] as String?;
    _parentCategorieId = snapshotData['parentCategorieId'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('subcategories')
          : FirebaseFirestore.instance.collectionGroup('subcategories');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('subcategories').doc(id);

  static Stream<SubcategoriesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SubcategoriesRecord.fromSnapshot(s));

  static Future<SubcategoriesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SubcategoriesRecord.fromSnapshot(s));

  static SubcategoriesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SubcategoriesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SubcategoriesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SubcategoriesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SubcategoriesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SubcategoriesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSubcategoriesRecordData({
  String? name,
  String? image,
  String? parentCategorieId,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'image': image,
      'parentCategorieId': parentCategorieId,
    }.withoutNulls,
  );

  return firestoreData;
}

class SubcategoriesRecordDocumentEquality
    implements Equality<SubcategoriesRecord> {
  const SubcategoriesRecordDocumentEquality();

  @override
  bool equals(SubcategoriesRecord? e1, SubcategoriesRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.image == e2?.image &&
        e1?.parentCategorieId == e2?.parentCategorieId;
  }

  @override
  int hash(SubcategoriesRecord? e) =>
      const ListEquality().hash([e?.name, e?.image, e?.parentCategorieId]);

  @override
  bool isValidKey(Object? o) => o is SubcategoriesRecord;
}
