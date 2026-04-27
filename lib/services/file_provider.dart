import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'api_service.dart';
import '../models/file_model.dart';

final filesProvider = FutureProvider<List<FileModel>>((ref) async {
  final apiService = ApiService();
  return apiService.getRecentFiles();
});

final openingFileIdProvider = StateProvider<String?>((ref) => null);