import 'dart:io';

import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../shared/models/file_model.dart';
import '../../../../core/services/api_service.dart';
import '../../../shared/provider/file_provider.dart';

class UploadFilePage extends ConsumerStatefulWidget {
  const UploadFilePage({super.key});

  @override
  ConsumerState<UploadFilePage> createState() => _UploadFilePageState();
}

class _UploadFilePageState extends ConsumerState<UploadFilePage> {
  FileModel? _selectedFile;
  String? _filePath;
  bool _isUploading = false;

  // Function to pick the file
  Future<void> _pickFile() async {
    final result = await FilePicker.pickFiles(
      type: FileType.any, // You can restrict this to images/docs later
      allowMultiple: false,
    );

    if (result != null) {
      setState(() {
        final file = result.files.first;

        _selectedFile = FileModel(
          fileName: file.name,
          fileSize: file.size,
          fileType: file.extension ?? 'application/octet-stream',
        );

        _filePath = file.path;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final navIndex = ref.watch(navigationIndexProvider);
    final bool isTab = navIndex == 1;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: !isTab
          ? IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          )
            : null,
        title: const Text('Upload to Vault'),
        backgroundColor: const Color.fromRGBO(14, 26, 59, 1.0),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // 1. The Selection Area
            GestureDetector(
              onTap: _isUploading ? null : _pickFile,
              child: Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color.fromRGBO(33, 150, 243, 0.5),
                    style: BorderStyle.solid,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.cloud_upload_outlined, size: 64, color: Colors.blue[800]),
                    const SizedBox(height: 12),
                    const Text('Tap to select a file', style: TextStyle(fontWeight: FontWeight.bold)),
                    const Text('Supported: Images, PDF, Docs, etc.', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // 2. The File Preview (Only shows if a file is picked)
            if (_selectedFile != null) _buildFilePreview(),

            const Spacer(),

            // 3. The Action Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: (_selectedFile == null || _isUploading) ? null : _startUpload,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromRGBO(30, 50, 65, 1.0),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: _isUploading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Confirm Upload'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilePreview() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: const Color.fromRGBO(0, 0, 0, 0.05), blurRadius: 10)],
      ),
      child: Row(
        children: [
          FaIcon(_selectedFile!.getIcon(), color: _selectedFile!.getIconColor(), size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_selectedFile!.fileName, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(_selectedFile!.getFileSize(), style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          IconButton(
            onPressed: () => setState(() => _selectedFile = null),
            icon: const Icon(Icons.close, color: Colors.red),
          )
        ],
      ),
    );
  }

  Future<void> _startUpload() async {
    setState(() => _isUploading = true);

    final apiService = ApiService();

    final response = await apiService.getPresignedUrl(_selectedFile!);

    if (response != null && response['uploadUrl'] != null) {
      final file = File(_filePath!);
      final success = await apiService.uploadToS3(response['uploadUrl'], file);

      if(success) {
        ref.invalidate(allFilesProvider);
        ref.invalidate(recentFilesProvider);
      }

      if(mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(success? 'Upload Successful!' : 'Upload Failed!'),
              duration: Duration(milliseconds: 700),
            ),
        );
      }
    } else {
      if(mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Metadata Handshake Failed'),
            duration: Duration(milliseconds: 700),
          ),
        );
      }
    }

    setState(() => _isUploading = false);
  }
}