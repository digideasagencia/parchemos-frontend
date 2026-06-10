import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class StoresRecord extends FirestoreRecord {
  StoresRecord._(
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

  // "approvedBy" field.
  DocumentReference? _approvedBy;
  DocumentReference? get approvedBy => _approvedBy;
  bool hasApprovedBy() => _approvedBy != null;

  // "logo" field.
  String? _logo;
  String get logo => _logo ?? '';
  bool hasLogo() => _logo != null;

  // "logoBlurHash" field.
  String? _logoBlurHash;
  String get logoBlurHash => _logoBlurHash ?? '';
  bool hasLogoBlurHash() => _logoBlurHash != null;

  // "coverProfile" field.
  String? _coverProfile;
  String get coverProfile => _coverProfile ?? '';
  bool hasCoverProfile() => _coverProfile != null;

  // "coverBlurHash" field.
  String? _coverBlurHash;
  String get coverBlurHash => _coverBlurHash ?? '';
  bool hasCoverBlurHash() => _coverBlurHash != null;

  // "personContact" field.
  String? _personContact;
  String get personContact => _personContact ?? '';
  bool hasPersonContact() => _personContact != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "featured" field.
  bool? _featured;
  bool get featured => _featured ?? false;
  bool hasFeatured() => _featured != null;

  // "profileCompleted" field.
  bool? _profileCompleted;
  bool get profileCompleted => _profileCompleted ?? false;
  bool hasProfileCompleted() => _profileCompleted != null;

  // "statusDelete" field.
  bool? _statusDelete;
  bool get statusDelete => _statusDelete ?? false;
  bool hasStatusDelete() => _statusDelete != null;

  // "categories" field.
  List<DataCategoriesStruct>? _categories;
  List<DataCategoriesStruct> get categories => _categories ?? const [];
  bool hasCategories() => _categories != null;

  // "deliveryPrice" field.
  double? _deliveryPrice;
  double get deliveryPrice => _deliveryPrice ?? 0.0;
  bool hasDeliveryPrice() => _deliveryPrice != null;

  // "deliveryTime" field.
  int? _deliveryTime;
  int get deliveryTime => _deliveryTime ?? 0;
  bool hasDeliveryTime() => _deliveryTime != null;

  // "order" field.
  int? _order;
  int get order => _order ?? 0;
  bool hasOrder() => _order != null;

  // "subcategories" field.
  List<DocumentReference>? _subcategories;
  List<DocumentReference> get subcategories => _subcategories ?? const [];
  bool hasSubcategories() => _subcategories != null;

  // "categorie" field.
  DocumentReference? _categorie;
  DocumentReference? get categorie => _categorie;
  bool hasCategorie() => _categorie != null;

  // "scheduleDescription" field.
  String? _scheduleDescription;
  String get scheduleDescription => _scheduleDescription ?? '';
  bool hasScheduleDescription() => _scheduleDescription != null;

  // "typeStore" field.
  String? _typeStore;
  String get typeStore => _typeStore ?? '';
  bool hasTypeStore() => _typeStore != null;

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
    _approvedBy = snapshotData['approvedBy'] as DocumentReference?;
    _logo = snapshotData['logo'] as String?;
    _logoBlurHash = snapshotData['logoBlurHash'] as String?;
    _coverProfile = snapshotData['coverProfile'] as String?;
    _coverBlurHash = snapshotData['coverBlurHash'] as String?;
    _personContact = snapshotData['personContact'] as String?;
    _status = snapshotData['status'] as String?;
    _featured = snapshotData['featured'] as bool?;
    _profileCompleted = snapshotData['profileCompleted'] as bool?;
    _statusDelete = snapshotData['statusDelete'] as bool?;
    _categories = getStructList(
      snapshotData['categories'],
      DataCategoriesStruct.fromMap,
    );
    _deliveryPrice = castToType<double>(snapshotData['deliveryPrice']);
    _deliveryTime = castToType<int>(snapshotData['deliveryTime']);
    _order = castToType<int>(snapshotData['order']);
    _subcategories = getDataList(snapshotData['subcategories']);
    _categorie = snapshotData['categorie'] as DocumentReference?;
    _scheduleDescription = snapshotData['scheduleDescription'] as String?;
    _typeStore = snapshotData['typeStore'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('stores');

  static Stream<StoresRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => StoresRecord.fromSnapshot(s));

  static Future<StoresRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => StoresRecord.fromSnapshot(s));

  static StoresRecord fromSnapshot(DocumentSnapshot snapshot) => StoresRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static StoresRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      StoresRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'StoresRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is StoresRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createStoresRecordData({
  DateTime? dateCreated,
  String? name,
  DataAddressStruct? address,
  String? description,
  DataConfigurationStoreStruct? configurationStore,
  DocumentReference? approvedBy,
  String? logo,
  String? logoBlurHash,
  String? coverProfile,
  String? coverBlurHash,
  String? personContact,
  String? status,
  bool? featured,
  bool? profileCompleted,
  bool? statusDelete,
  double? deliveryPrice,
  int? deliveryTime,
  int? order,
  DocumentReference? categorie,
  String? scheduleDescription,
  String? typeStore,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'dateCreated': dateCreated,
      'name': name,
      'address': DataAddressStruct().toMap(),
      'description': description,
      'configurationStore': DataConfigurationStoreStruct().toMap(),
      'approvedBy': approvedBy,
      'logo': logo,
      'logoBlurHash': logoBlurHash,
      'coverProfile': coverProfile,
      'coverBlurHash': coverBlurHash,
      'personContact': personContact,
      'status': status,
      'featured': featured,
      'profileCompleted': profileCompleted,
      'statusDelete': statusDelete,
      'deliveryPrice': deliveryPrice,
      'deliveryTime': deliveryTime,
      'order': order,
      'categorie': categorie,
      'scheduleDescription': scheduleDescription,
      'typeStore': typeStore,
    }.withoutNulls,
  );

  // Handle nested data for "address" field.
  addDataAddressStructData(firestoreData, address, 'address');

  // Handle nested data for "configurationStore" field.
  addDataConfigurationStoreStructData(
      firestoreData, configurationStore, 'configurationStore');

  return firestoreData;
}

class StoresRecordDocumentEquality implements Equality<StoresRecord> {
  const StoresRecordDocumentEquality();

  @override
  bool equals(StoresRecord? e1, StoresRecord? e2) {
    const listEquality = ListEquality();
    return e1?.dateCreated == e2?.dateCreated &&
        e1?.name == e2?.name &&
        e1?.address == e2?.address &&
        e1?.description == e2?.description &&
        e1?.configurationStore == e2?.configurationStore &&
        e1?.approvedBy == e2?.approvedBy &&
        e1?.logo == e2?.logo &&
        e1?.logoBlurHash == e2?.logoBlurHash &&
        e1?.coverProfile == e2?.coverProfile &&
        e1?.coverBlurHash == e2?.coverBlurHash &&
        e1?.personContact == e2?.personContact &&
        e1?.status == e2?.status &&
        e1?.featured == e2?.featured &&
        e1?.profileCompleted == e2?.profileCompleted &&
        e1?.statusDelete == e2?.statusDelete &&
        listEquality.equals(e1?.categories, e2?.categories) &&
        e1?.deliveryPrice == e2?.deliveryPrice &&
        e1?.deliveryTime == e2?.deliveryTime &&
        e1?.order == e2?.order &&
        listEquality.equals(e1?.subcategories, e2?.subcategories) &&
        e1?.categorie == e2?.categorie &&
        e1?.scheduleDescription == e2?.scheduleDescription &&
        e1?.typeStore == e2?.typeStore;
  }

  @override
  int hash(StoresRecord? e) => const ListEquality().hash([
        e?.dateCreated,
        e?.name,
        e?.address,
        e?.description,
        e?.configurationStore,
        e?.approvedBy,
        e?.logo,
        e?.logoBlurHash,
        e?.coverProfile,
        e?.coverBlurHash,
        e?.personContact,
        e?.status,
        e?.featured,
        e?.profileCompleted,
        e?.statusDelete,
        e?.categories,
        e?.deliveryPrice,
        e?.deliveryTime,
        e?.order,
        e?.subcategories,
        e?.categorie,
        e?.scheduleDescription,
        e?.typeStore
      ]);

  @override
  bool isValidKey(Object? o) => o is StoresRecord;
}
