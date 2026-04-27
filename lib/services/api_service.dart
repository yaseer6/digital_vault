import 'dart:convert';
import 'dart:io';
import 'package:digital_vault/models/file_model.dart';
import 'package:http/http.dart' as http;
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiService {
  static final String _baseUrl = dotenv.get('BASE_URL');
  static List<FileModel> _cachedFiles = [];
  static bool _isCached = false;

  Future<Map<String, dynamic>?> getPresignedUrl(FileModel fileMetadata) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/files'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(fileMetadata.toJson()),
      );

      if(response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        // print('Failed to get url: ${response.body}');
        return null;
      }
    } catch (err) {
      // print('Error calling lambda $err');
      return null;
    }
  }

  Future<bool> uploadToS3(String uploadUrl, File file) async {
    try {
      final bytes = await file.readAsBytes();

      final response = await http.put(
        Uri.parse(uploadUrl),
        body: bytes,
      );

      return response.statusCode == 200;
    } catch (e) {
      // print('Error uploading to S3: $e');
      return false;
    }
  }

  static Future<List<FileModel>> fetchFiles() async {
    // if(_isCached) return _cachedFiles;

    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/files'),
        headers: {
          "Content-Type": "application/json"
        }
      );

      if(response.statusCode == 200) {
        List<dynamic> files = jsonDecode(response.body);

        _cachedFiles = files.map((file) => FileModel.fromJson(file)).toList();
        _isCached = true;
        return _cachedFiles;
      } else {
        // print('Server Error: ${response.statusCode}');
        return [];
      }
    } catch (err) {
      // print('Network Error: $err');
      return [];
    }
  }

  Future<void> downloadAndOpenFile(String fileName, String url) async {
    try {
      final tempDir = await getTemporaryDirectory();
      final filePath = '${tempDir.path}/$fileName';
      final file = File(filePath);

      if(await file.exists()) {
        await OpenFilex.open(filePath);
        return;
      }

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        // 4. Write bytes to the local file
        await file.writeAsBytes(response.bodyBytes);

        // 5. Open the file
        await OpenFilex.open(filePath);
      }
    } catch (err) {
      print('Error Occurred: $err');
    }
  }

  Future<List<FileModel>> getRecentFiles() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/files')); // Your AWS URL
      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body);
        List<FileModel> files = body.map((json) => FileModel.fromJson(json)).toList();

        // Sort by date (newest first) and take the first 5
        files.sort((a, b) => b.uploadedAt!.compareTo(a.uploadedAt!));
        return files.take(5).toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }
}