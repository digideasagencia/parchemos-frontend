import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserRecord extends FirestoreRecord {
  UserRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "role" field.
  String? _role;
  String get role => _role ?? '';
  bool hasRole() => _role != null;

  // "address" field.
  DataAddressStruct? _address;
  DataAddressStruct get address => _address ?? DataAddressStruct();
  bool hasAddress() => _address != null;

  // "lastViewNotifications" field.
  DateTime? _lastViewNotifications;
  DateTime? get lastViewNotifications => _lastViewNotifications;
  bool hasLastViewNotifications() => _lastViewNotifications != null;

  // "lastSession" field.
  DateTime? _lastSession;
  DateTime? get lastSession => _lastSession;
  bool hasLastSession() => _lastSession != null;

  // "dataRoleBasic" field.
  DataRoleBasicStruct? _dataRoleBasic;
  DataRoleBasicStruct get dataRoleBasic =>
      _dataRoleBasic ?? DataRoleBasicStruct();
  bool hasDataRoleBasic() => _dataRoleBasic != null;

  // "profileCompleted" field.
  bool? _profileCompleted;
  bool get profileCompleted => _profileCompleted ?? false;
  bool hasProfileCompleted() => _profileCompleted != null;

  // "userDelete" field.
  bool? _userDelete;
  bool get userDelete => _userDelete ?? false;
  bool hasUserDelete() => _userDelete != null;

  // "optionsRolePermission" field.
  List<String>? _optionsRolePermission;
  List<String> get optionsRolePermission => _optionsRolePermission ?? const [];
  bool hasOptionsRolePermission() => _optionsRolePermission != null;

  // "geopoint" field.
  LatLng? _geopoint;
  LatLng? get geopoint => _geopoint;
  bool hasGeopoint() => _geopoint != null;

  // "firstName" field.
  String? _firstName;
  String get firstName => _firstName ?? '';
  bool hasFirstName() => _firstName != null;

  // "lastName" field.
  String? _lastName;
  String get lastName => _lastName ?? '';
  bool hasLastName() => _lastName != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _role = snapshotData['role'] as String?;
    _address = snapshotData['address'] is DataAddressStruct
        ? snapshotData['address']
        : DataAddressStruct.maybeFromMap(snapshotData['address']);
    _lastViewNotifications = snapshotData['lastViewNotifications'] as DateTime?;
    _lastSession = snapshotData['lastSession'] as DateTime?;
    _dataRoleBasic = snapshotData['dataRoleBasic'] is DataRoleBasicStruct
        ? snapshotData['dataRoleBasic']
        : DataRoleBasicStruct.maybeFromMap(snapshotData['dataRoleBasic']);
    _profileCompleted = snapshotData['profileCompleted'] as bool?;
    _userDelete = snapshotData['userDelete'] as bool?;
    _optionsRolePermission = getDataList(snapshotData['optionsRolePermission']);
    _geopoint = snapshotData['geopoint'] as LatLng?;
    _firstName = snapshotData['firstName'] as String?;
    _lastName = snapshotData['lastName'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('user');

  static Stream<UserRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UserRecord.fromSnapshot(s));

  static Future<UserRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UserRecord.fromSnapshot(s));

  static UserRecord fromSnapshot(DocumentSnapshot snapshot) => UserRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UserRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UserRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UserRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UserRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUserRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? role,
  DataAddressStruct? address,
  DateTime? lastViewNotifications,
  DateTime? lastSession,
  DataRoleBasicStruct? dataRoleBasic,
  bool? profileCompleted,
  bool? userDelete,
  LatLng? geopoint,
  String? firstName,
  String? lastName,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'role': role,
      'address': DataAddressStruct().toMap(),
      'lastViewNotifications': lastViewNotifications,
      'lastSession': lastSession,
      'dataRoleBasic': DataRoleBasicStruct().toMap(),
      'profileCompleted': profileCompleted,
      'userDelete': userDelete,
      'geopoint': geopoint,
      'firstName': firstName,
      'lastName': lastName,
    }.withoutNulls,
  );

  // Handle nested data for "address" field.
  addDataAddressStructData(firestoreData, address, 'address');

  // Handle nested data for "dataRoleBasic" field.
  addDataRoleBasicStructData(firestoreData, dataRoleBasic, 'dataRoleBasic');

  return firestoreData;
}

class UserRecordDocumentEquality implements Equality<UserRecord> {
  const UserRecordDocumentEquality();

  @override
  bool equals(UserRecord? e1, UserRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.role == e2?.role &&
        e1?.address == e2?.address &&
        e1?.lastViewNotifications == e2?.lastViewNotifications &&
        e1?.lastSession == e2?.lastSession &&
        e1?.dataRoleBasic == e2?.dataRoleBasic &&
        e1?.profileCompleted == e2?.profileCompleted &&
        e1?.userDelete == e2?.userDelete &&
        listEquality.equals(
            e1?.optionsRolePermission, e2?.optionsRolePermission) &&
        e1?.geopoint == e2?.geopoint &&
        e1?.firstName == e2?.firstName &&
        e1?.lastName == e2?.lastName;
  }

  @override
  int hash(UserRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.role,
        e?.address,
        e?.lastViewNotifications,
        e?.lastSession,
        e?.dataRoleBasic,
        e?.profileCompleted,
        e?.userDelete,
        e?.optionsRolePermission,
        e?.geopoint,
        e?.firstName,
        e?.lastName
      ]);

  @override
  bool isValidKey(Object? o) => o is UserRecord;
}
