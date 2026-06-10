import 'package:flutter/material.dart';
import 'flutter_flow/request_manager.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/api_requests/api_manager.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:csv/csv.dart';
import 'package:synchronized/synchronized.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    secureStorage = FlutterSecureStorage();
    await _safeInitAsync(() async {
      if (await secureStorage.read(key: 'ff_apiKeyGoogleMaps') != null) {
        try {
          final serializedData =
              await secureStorage.getString('ff_apiKeyGoogleMaps') ?? '{}';
          _apiKeyGoogleMaps = ApiKeyGoogleMapStruct.fromSerializableMap(
              jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    await _safeInitAsync(() async {
      _storeActiveCar =
          (await secureStorage.getString('ff_storeActiveCar'))?.ref ??
              _storeActiveCar;
    });
    await _safeInitAsync(() async {
      _myCar = (await secureStorage.getStringList('ff_myCar'))
              ?.map((x) {
                try {
                  return DataItemCarStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _myCar;
    });
    await _safeInitAsync(() async {
      if (await secureStorage.read(key: 'ff_myLocation') != null) {
        try {
          final serializedData =
              await secureStorage.getString('ff_myLocation') ?? '{}';
          _myLocation =
              DataAddressStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late FlutterSecureStorage secureStorage;

  ApiKeyGoogleMapStruct _apiKeyGoogleMaps =
      ApiKeyGoogleMapStruct.fromSerializableMap(jsonDecode(
          '{\"web\":\"AIzaSyBcsTOxxO9386lGMUnvvA_xBHggn0EeuH8\",\"ios\":\"AIzaSyBFFk6JTkgNrxu9gTCfSTkxv8TAZAcrxwc\",\"android\":\"AIzaSyAwfHau5l7pyIMCzk_0EHVBq3MWNlO2l9I\"}'));
  ApiKeyGoogleMapStruct get apiKeyGoogleMaps => _apiKeyGoogleMaps;
  set apiKeyGoogleMaps(ApiKeyGoogleMapStruct value) {
    _apiKeyGoogleMaps = value;
    secureStorage.setString('ff_apiKeyGoogleMaps', value.serialize());
  }

  void deleteApiKeyGoogleMaps() {
    secureStorage.delete(key: 'ff_apiKeyGoogleMaps');
  }

  void updateApiKeyGoogleMapsStruct(Function(ApiKeyGoogleMapStruct) updateFn) {
    updateFn(_apiKeyGoogleMaps);
    secureStorage.setString(
        'ff_apiKeyGoogleMaps', _apiKeyGoogleMaps.serialize());
  }

  DocumentReference? _storeActiveCar;
  DocumentReference? get storeActiveCar => _storeActiveCar;
  set storeActiveCar(DocumentReference? value) {
    _storeActiveCar = value;
    value != null
        ? secureStorage.setString('ff_storeActiveCar', value.path)
        : secureStorage.remove('ff_storeActiveCar');
  }

  void deleteStoreActiveCar() {
    secureStorage.delete(key: 'ff_storeActiveCar');
  }

  List<DataItemCarStruct> _myCar = [];
  List<DataItemCarStruct> get myCar => _myCar;
  set myCar(List<DataItemCarStruct> value) {
    _myCar = value;
    secureStorage.setStringList(
        'ff_myCar', value.map((x) => x.serialize()).toList());
  }

  void deleteMyCar() {
    secureStorage.delete(key: 'ff_myCar');
  }

  void addToMyCar(DataItemCarStruct value) {
    myCar.add(value);
    secureStorage.setStringList(
        'ff_myCar', _myCar.map((x) => x.serialize()).toList());
  }

  void removeFromMyCar(DataItemCarStruct value) {
    myCar.remove(value);
    secureStorage.setStringList(
        'ff_myCar', _myCar.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromMyCar(int index) {
    myCar.removeAt(index);
    secureStorage.setStringList(
        'ff_myCar', _myCar.map((x) => x.serialize()).toList());
  }

  void updateMyCarAtIndex(
    int index,
    DataItemCarStruct Function(DataItemCarStruct) updateFn,
  ) {
    myCar[index] = updateFn(_myCar[index]);
    secureStorage.setStringList(
        'ff_myCar', _myCar.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInMyCar(int index, DataItemCarStruct value) {
    myCar.insert(index, value);
    secureStorage.setStringList(
        'ff_myCar', _myCar.map((x) => x.serialize()).toList());
  }

  DataAddressStruct _myLocation = DataAddressStruct();
  DataAddressStruct get myLocation => _myLocation;
  set myLocation(DataAddressStruct value) {
    _myLocation = value;
    secureStorage.setString('ff_myLocation', value.serialize());
  }

  void deleteMyLocation() {
    secureStorage.delete(key: 'ff_myLocation');
  }

  void updateMyLocationStruct(Function(DataAddressStruct) updateFn) {
    updateFn(_myLocation);
    secureStorage.setString('ff_myLocation', _myLocation.serialize());
  }

  final _bannersHomeManager =
      StreamRequestManager<List<ImagesPublicityRecord>>();
  Stream<List<ImagesPublicityRecord>> bannersHome({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<ImagesPublicityRecord>> Function() requestFn,
  }) =>
      _bannersHomeManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearBannersHomeCache() => _bannersHomeManager.clear();
  void clearBannersHomeCacheKey(String? uniqueKey) =>
      _bannersHomeManager.clearRequest(uniqueKey);

  final _categoriesStoresManager =
      StreamRequestManager<List<CategoriesRecord>>();
  Stream<List<CategoriesRecord>> categoriesStores({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<CategoriesRecord>> Function() requestFn,
  }) =>
      _categoriesStoresManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCategoriesStoresCache() => _categoriesStoresManager.clear();
  void clearCategoriesStoresCacheKey(String? uniqueKey) =>
      _categoriesStoresManager.clearRequest(uniqueKey);

  final _allStoresManager = StreamRequestManager<List<StoresRecord>>();
  Stream<List<StoresRecord>> allStores({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<StoresRecord>> Function() requestFn,
  }) =>
      _allStoresManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearAllStoresCache() => _allStoresManager.clear();
  void clearAllStoresCacheKey(String? uniqueKey) =>
      _allStoresManager.clearRequest(uniqueKey);

  final _categoriesEventsManager =
      StreamRequestManager<List<CategoriesRecord>>();
  Stream<List<CategoriesRecord>> categoriesEvents({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<CategoriesRecord>> Function() requestFn,
  }) =>
      _categoriesEventsManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCategoriesEventsCache() => _categoriesEventsManager.clear();
  void clearCategoriesEventsCacheKey(String? uniqueKey) =>
      _categoriesEventsManager.clearRequest(uniqueKey);

  final _allEventsManager = StreamRequestManager<List<EventsRecord>>();
  Stream<List<EventsRecord>> allEvents({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<EventsRecord>> Function() requestFn,
  }) =>
      _allEventsManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearAllEventsCache() => _allEventsManager.clear();
  void clearAllEventsCacheKey(String? uniqueKey) =>
      _allEventsManager.clearRequest(uniqueKey);

  final _detailsStoreManager = StreamRequestManager<StoresRecord>();
  Stream<StoresRecord> detailsStore({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<StoresRecord> Function() requestFn,
  }) =>
      _detailsStoreManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDetailsStoreCache() => _detailsStoreManager.clear();
  void clearDetailsStoreCacheKey(String? uniqueKey) =>
      _detailsStoreManager.clearRequest(uniqueKey);

  final _detailsEventManager = FutureRequestManager<EventsRecord>();
  Future<EventsRecord> detailsEvent({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<EventsRecord> Function() requestFn,
  }) =>
      _detailsEventManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDetailsEventCache() => _detailsEventManager.clear();
  void clearDetailsEventCacheKey(String? uniqueKey) =>
      _detailsEventManager.clearRequest(uniqueKey);

  final _attractionForCategorieManager =
      StreamRequestManager<List<EventsRecord>>();
  Stream<List<EventsRecord>> attractionForCategorie({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<EventsRecord>> Function() requestFn,
  }) =>
      _attractionForCategorieManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearAttractionForCategorieCache() =>
      _attractionForCategorieManager.clear();
  void clearAttractionForCategorieCacheKey(String? uniqueKey) =>
      _attractionForCategorieManager.clearRequest(uniqueKey);

  final _bannersHomeApiManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> bannersHomeApi({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _bannersHomeApiManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearBannersHomeApiCache() => _bannersHomeApiManager.clear();
  void clearBannersHomeApiCacheKey(String? uniqueKey) =>
      _bannersHomeApiManager.clearRequest(uniqueKey);

  final _singleImagePublicityManager =
      FutureRequestManager<ImagesPublicityRecord>();
  Future<ImagesPublicityRecord> singleImagePublicity({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ImagesPublicityRecord> Function() requestFn,
  }) =>
      _singleImagePublicityManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearSingleImagePublicityCache() => _singleImagePublicityManager.clear();
  void clearSingleImagePublicityCacheKey(String? uniqueKey) =>
      _singleImagePublicityManager.clearRequest(uniqueKey);

  final _contestEventHomeApiManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> contestEventHomeApi({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _contestEventHomeApiManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearContestEventHomeApiCache() => _contestEventHomeApiManager.clear();
  void clearContestEventHomeApiCacheKey(String? uniqueKey) =>
      _contestEventHomeApiManager.clearRequest(uniqueKey);
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

extension FlutterSecureStorageExtensions on FlutterSecureStorage {
  static final _lock = Lock();

  Future<void> writeSync({required String key, String? value}) async =>
      await _lock.synchronized(() async {
        await write(key: key, value: value);
      });

  void remove(String key) => delete(key: key);

  Future<String?> getString(String key) async => await read(key: key);
  Future<void> setString(String key, String value) async =>
      await writeSync(key: key, value: value);

  Future<bool?> getBool(String key) async => (await read(key: key)) == 'true';
  Future<void> setBool(String key, bool value) async =>
      await writeSync(key: key, value: value.toString());

  Future<int?> getInt(String key) async =>
      int.tryParse(await read(key: key) ?? '');
  Future<void> setInt(String key, int value) async =>
      await writeSync(key: key, value: value.toString());

  Future<double?> getDouble(String key) async =>
      double.tryParse(await read(key: key) ?? '');
  Future<void> setDouble(String key, double value) async =>
      await writeSync(key: key, value: value.toString());

  Future<List<String>?> getStringList(String key) async =>
      await read(key: key).then((result) {
        if (result == null || result.isEmpty) {
          return null;
        }
        return CsvToListConverter()
            .convert(result)
            .first
            .map((e) => e.toString())
            .toList();
      });
  Future<void> setStringList(String key, List<String> value) async =>
      await writeSync(key: key, value: ListToCsvConverter().convert([value]));
}
