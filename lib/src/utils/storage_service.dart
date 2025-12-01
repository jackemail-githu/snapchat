import 'package:get_storage/get_storage.dart';

class StorageService {
  static Future<void> writeData({required String key, required dynamic data}) async{
    try {
      await GetStorage().write(key, data);
    } catch(e) {
      print("Error $e");
    }
  }

  static dynamic getInfo(String key) async {
    final data = GetStorage().read(key);
    return data;
  }
}