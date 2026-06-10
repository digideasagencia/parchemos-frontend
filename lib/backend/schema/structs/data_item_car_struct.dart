// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DataItemCarStruct extends FFFirebaseStruct {
  DataItemCarStruct({
    DocumentReference? refItem,
    String? comment,
    DateTime? dateAdd,
    String? name,
    double? price,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _refItem = refItem,
        _comment = comment,
        _dateAdd = dateAdd,
        _name = name,
        _price = price,
        super(firestoreUtilData);

  // "refItem" field.
  DocumentReference? _refItem;
  DocumentReference? get refItem => _refItem;
  set refItem(DocumentReference? val) => _refItem = val;

  bool hasRefItem() => _refItem != null;

  // "comment" field.
  String? _comment;
  String get comment => _comment ?? '';
  set comment(String? val) => _comment = val;

  bool hasComment() => _comment != null;

  // "dateAdd" field.
  DateTime? _dateAdd;
  DateTime? get dateAdd => _dateAdd;
  set dateAdd(DateTime? val) => _dateAdd = val;

  bool hasDateAdd() => _dateAdd != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  set price(double? val) => _price = val;

  void incrementPrice(double amount) => price = price + amount;

  bool hasPrice() => _price != null;

  static DataItemCarStruct fromMap(Map<String, dynamic> data) =>
      DataItemCarStruct(
        refItem: data['refItem'] as DocumentReference?,
        comment: data['comment'] as String?,
        dateAdd: data['dateAdd'] as DateTime?,
        name: data['name'] as String?,
        price: castToType<double>(data['price']),
      );

  static DataItemCarStruct? maybeFromMap(dynamic data) => data is Map
      ? DataItemCarStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'refItem': _refItem,
        'comment': _comment,
        'dateAdd': _dateAdd,
        'name': _name,
        'price': _price,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'refItem': serializeParam(
          _refItem,
          ParamType.DocumentReference,
        ),
        'comment': serializeParam(
          _comment,
          ParamType.String,
        ),
        'dateAdd': serializeParam(
          _dateAdd,
          ParamType.DateTime,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'price': serializeParam(
          _price,
          ParamType.double,
        ),
      }.withoutNulls;

  static DataItemCarStruct fromSerializableMap(Map<String, dynamic> data) =>
      DataItemCarStruct(
        refItem: deserializeParam(
          data['refItem'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['stores', 'items'],
        ),
        comment: deserializeParam(
          data['comment'],
          ParamType.String,
          false,
        ),
        dateAdd: deserializeParam(
          data['dateAdd'],
          ParamType.DateTime,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        price: deserializeParam(
          data['price'],
          ParamType.double,
          false,
        ),
      );

  @override
  String toString() => 'DataItemCarStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DataItemCarStruct &&
        refItem == other.refItem &&
        comment == other.comment &&
        dateAdd == other.dateAdd &&
        name == other.name &&
        price == other.price;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([refItem, comment, dateAdd, name, price]);
}

DataItemCarStruct createDataItemCarStruct({
  DocumentReference? refItem,
  String? comment,
  DateTime? dateAdd,
  String? name,
  double? price,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DataItemCarStruct(
      refItem: refItem,
      comment: comment,
      dateAdd: dateAdd,
      name: name,
      price: price,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DataItemCarStruct? updateDataItemCarStruct(
  DataItemCarStruct? dataItemCar, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    dataItemCar
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDataItemCarStructData(
  Map<String, dynamic> firestoreData,
  DataItemCarStruct? dataItemCar,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (dataItemCar == null) {
    return;
  }
  if (dataItemCar.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && dataItemCar.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final dataItemCarData =
      getDataItemCarFirestoreData(dataItemCar, forFieldValue);
  final nestedData =
      dataItemCarData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = dataItemCar.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDataItemCarFirestoreData(
  DataItemCarStruct? dataItemCar, [
  bool forFieldValue = false,
]) {
  if (dataItemCar == null) {
    return {};
  }
  final firestoreData = mapToFirestore(dataItemCar.toMap());

  // Add any Firestore field values
  mapToFirestore(dataItemCar.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDataItemCarListFirestoreData(
  List<DataItemCarStruct>? dataItemCars,
) =>
    dataItemCars?.map((e) => getDataItemCarFirestoreData(e, true)).toList() ??
    [];
