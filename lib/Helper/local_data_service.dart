import 'package:get_storage/get_storage.dart';

class LocalDataService {
  final String boxName;

  late final GetStorage _box;

  LocalDataService(this.boxName) {
    _box = GetStorage(boxName);
  }

  Future<void> save(dynamic data, String key) async {
    _box.write(key, data);
  }

  dynamic read(key) {
    return _box.read(key);
  }
}
