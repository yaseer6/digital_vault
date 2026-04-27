import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class FileModel {
  final String? pk;
  final String? sk;
  final String? fileId;
  final String fileName;
  final String fileType;
  final int fileSize;
  final String? s3Key;
  final DateTime? uploadedAt;
  final String? downloadUrl;

  const FileModel({
    this.pk,
    this.sk,
    this.fileId,
    required this.fileName,
    required this.fileType,
    required this.fileSize,
    this.s3Key,
    this.uploadedAt,
    this.downloadUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'fileName': fileName,
      'fileType': fileType,
      'fileSize': fileSize,
    };
  }

  factory FileModel.fromJson(Map<String, dynamic> file) {
    return FileModel(
      pk: file['pk'],
      sk: file['sk'],
      fileId: file['fileId'],
      fileName: file['fileName'],
      fileType: file['fileType'],
      fileSize: file['fileSize'],
      s3Key: file['s3Key'],
      uploadedAt: DateTime.parse(file['uploadedAt']),
      downloadUrl: file['downloadUrl'],
    );
  }

  String getFileSize() {
    if(fileSize < 1024) {
      return '$fileSize Bytes';
    } else if(fileSize >= 1024 && fileSize < (1024*1024)) {
      return '${(fileSize/1024).toStringAsFixed(2)} KB';
    } else if(fileSize >= (1024*1024) && fileSize < (1024*1024*1024)) {
      return '${(fileSize/(1024*1024)).toStringAsFixed(2)} MB';
    } else {
      return '${(fileSize/(1024*1024*1024)).toStringAsFixed(2)} GB';
    }
  }

  FaIconData getIcon() {
    // Convert to lowercase just in case some come back as "JPG" or "Pdf"
    final type = fileType.toLowerCase();

    switch (type) {
      case 'jpg':
      case 'jpeg':
      case 'png':
      case 'webp':
      case 'heic':
        return FontAwesomeIcons.image;
      case 'pdf':
        return FontAwesomeIcons.solidFilePdf;
      case 'mp4':
      case 'mov':
      case 'avi':
        return FontAwesomeIcons.video;
      case 'doc':
      case 'docx':
        return FontAwesomeIcons.solidFileWord;
      case 'xls':
      case 'xlsx':
      case 'csv':
        return FontAwesomeIcons.solidFileExcel;
      case 'mp3':
      case 'wav':
      case 'opus':
        return FontAwesomeIcons.solidFileAudio;
      case 'zip':
      case 'rar':
        return FontAwesomeIcons.fileZipper;
      default:
        return FontAwesomeIcons.solidFile;
    }
  }

  Color getIconColor() {
    final type = fileType.toLowerCase();

    if (['jpg', 'jpeg', 'png', 'webp'].contains(type)) return Colors.purple;
    if (type == 'pdf') return Colors.red;
    if (['xls', 'xlsx', 'csv'].contains(type)) return Colors.green;
    if (['mp4', 'mov'].contains(type)) return Colors.orange;

    return Colors.blue;
  }
}