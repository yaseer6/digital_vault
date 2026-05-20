import 'package:digital_vault/core/services/storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:storage_space/storage_space.dart';
import '../../core/services/api_service.dart';
import '../models/file_model.dart';


final storageProvider = FutureProvider<StorageSpace>((ref) async {
  return StorageService().getStorageInfo();
});

final navigationIndexProvider = StateProvider<int>((ref) => 0);

final allFilesProvider = FutureProvider<List<FileModel>>((ref) async {
  return ApiService().fetchFiles();
});

final recentFilesProvider = Provider<AsyncValue<List<FileModel>>>((ref) {
  final allFilesAsync = ref.watch(allFilesProvider);

  return allFilesAsync.whenData((files) {
      final sortedList = files..sort((a, b) => b.uploadedAt!.compareTo(a.uploadedAt!));
      return sortedList.take(5).toList();
    },
  );
});

final isCategorySearchbarActiveProvider = StateProvider<bool>((ref) => false);

final filteredCategoryFilesProvider = Provider.family<List<FileModel>, Category>((ref, category) {
  final allFiles = ref.watch(allFilesProvider).value ?? [];
  final query = ref.watch(searchProvider).toLowerCase();
  late final List<FileModel> categoryList;

  if(category == Category.all) return allFiles;

  categoryList = allFiles.where((file) => file.category == category).toList();

  if(query.isEmpty) return categoryList;
  return categoryList.where((file) => file.fileName.toLowerCase().contains(query)).toList();
});

final openingFileIdProvider = StateProvider<String?>((ref) => null);

final searchProvider = StateProvider<String>((ref) => '');

final filteredFilesProvider = Provider<List<FileModel>>((ref) {
  final allFiles = ref
      .watch(allFilesProvider)
      .value ?? [];
  final query = ref.watch(searchProvider).toLowerCase();

  if (query.isEmpty) return allFiles;

  return allFiles
      .where((file) => file.fileName.toLowerCase().contains(query))
      .toList();
});