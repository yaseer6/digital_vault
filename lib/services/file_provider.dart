import 'package:digital_vault/services/storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:storage_space/storage_space.dart';
import 'api_service.dart';
import '../models/file_model.dart';

final filesProvider = FutureProvider<List<FileModel>>((ref) async {
  return ApiService().fetchFiles();
});

final recentFilesProvider = FutureProvider((ref) async {
  return ApiService().getRecentFiles();
});

final categoryFilesProvider = Provider.family<List<FileModel>, String>((ref, category) {
  final allFiles = ref.watch(filesProvider).value ?? [];


  // will add category field in FileModel to shave down the code to a single line
  switch(category.toLowerCase()) {
    case 'all':
      return allFiles;
    case 'images':
      return allFiles.where((file) =>
          ['jpg', 'jpeg', 'png', 'webp', 'heic'].contains(
              file.fileType.toLowerCase())).toList();
    case 'videos':
      return allFiles
          .where((file) =>
          ['mp4', 'mov', 'avi', 'mkv'].contains(file.fileType.toLowerCase()))
          .toList();
    case 'documents':
      return allFiles.where((file) =>
          ['doc', 'docx', 'xls', 'xlsx', 'pdf', 'csv', 'txt', 'zip', 'rar']
              .contains(file.fileType.toLowerCase())).toList();
    case 'audio':
      return allFiles
          .where((file) =>
          ['mp3', 'wav', 'opus'].contains(file.fileType.toLowerCase()))
          .toList();
    default:
      return [];
  }
});

final openingFileIdProvider = StateProvider<String?>((ref) => null);

final storageProvider = FutureProvider<StorageSpace>((ref) async {
  return StorageService().getStorageInfo();
});