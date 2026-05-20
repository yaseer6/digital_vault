import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

enum Category { image, video, audio, document, download, other, all }

class FileModel {
  final String? pk;
  final String? sk;
  final String? fileId;
  final String fileName;
  final String fileType;
  final int fileSize;
  final Category category;
  final String? s3Key;
  final DateTime? uploadedAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;
  final String? status;
  final String? downloadUrl;

  const FileModel._({
    this.pk,
    this.sk,
    this.fileId,
    required this.fileName,
    required this.fileType,
    required this.fileSize,
    required this.category,
    this.s3Key,
    this.uploadedAt,
    this.updatedAt,
    this.deletedAt,
    this.status,
    this.downloadUrl,
  });

  factory FileModel({
    String? pk,
    String? sk,
    String? fileId,
    required String fileName,
    required String fileType,
    required int fileSize,
    String? s3Key,
    DateTime? uploadedAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    String? status,
    String? downloadUrl,
  }) {
    return FileModel._(
      pk: pk,
      sk: sk,
      fileId: fileId,
      fileName: fileName,
      fileType: fileType,
      fileSize: fileSize,
      category: _detectCategory(fileType),
      s3Key: s3Key,
      uploadedAt: uploadedAt,
      updatedAt: updatedAt,
      deletedAt: deletedAt,
      status: status,
      downloadUrl: downloadUrl,
    );
  }

  Map<String, dynamic> toJson() {
    return {'fileName': fileName, 'fileType': fileType, 'fileSize': fileSize};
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
      updatedAt: DateTime.parse(file['updatedAt']),
      deletedAt: file['deletedAt'] == null ? null: DateTime.parse(file['deletedAt']),
      status: file['status'],
      downloadUrl: file['downloadUrl'],
    );
  }

  static Category _detectCategory(String fileType) {
    final type = fileType.toLowerCase();

    if (['jpg', 'jpeg', 'png', 'webp', 'heic'].contains(type)) {
      return Category.image;
    }

    if (['mp4', 'mov', 'avi'].contains(type)) {
      return Category.video;
    }

    if (['mp3', 'wav', 'opus'].contains(type)) {
      return Category.audio;
    }

    if (['pdf', 'doc', 'docx', 'xls', 'xlsx', 'csv'].contains(type)) {
      return Category.document;
    }

    return Category.other;
  }

  String getFileSize() {
    if (fileSize < 1024) {
      return '$fileSize Bytes';
    } else if (fileSize >= 1024 && fileSize < (1024 * 1024)) {
      return '${(fileSize / 1024).toStringAsFixed(2)} KB';
    } else if (fileSize >= (1024 * 1024) && fileSize < (1024 * 1024 * 1024)) {
      return '${(fileSize / (1024 * 1024)).toStringAsFixed(2)} MB';
    } else {
      return '${(fileSize / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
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
