import 'package:storage_space/storage_space.dart';

class StorageService {
  Future<StorageSpace> getStorageInfo() async {
    return await getStorageSpace(
        lowOnSpaceThreshold: 2 * 1024 * 1024 * 1024,
        fractionDigits: 2,
    );
  }
}