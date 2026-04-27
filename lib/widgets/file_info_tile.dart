import 'package:digital_vault/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import '../models/file_model.dart';

enum FileAction { share, delete, rename }

class FileInfoTile extends StatefulWidget {
  final FileModel file;

  const FileInfoTile({
    super.key,
    required this.file,
  });

  @override
  State<FileInfoTile> createState() => _FileInfoTileState();
}

class _FileInfoTileState extends State<FileInfoTile> with WidgetsBindingObserver {
  bool _isOpening = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _isOpening) {
      setState(() => _isOpening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        if(_isOpening) return;

        setState(() {
          _isOpening = true;
        });

        try {
          await ApiService().downloadAndOpenFile(widget.file.fileName, widget.file.downloadUrl!);
        } catch (e) {
          if(context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Failed to open file")),
            );
          }
        }
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: const Color.fromRGBO(0, 0, 0, 0.05), blurRadius: 10)],
        ),
        child: Row(
          children: [
            Container(
              alignment: Alignment.center,
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: widget.file.getIconColor().withAlpha(26),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Stack(
                children: [
                  Opacity(
                    opacity: _isOpening? 0.3: 1.0,
                    child: FaIcon(
                      widget.file.getIcon(),
                      color: widget.file.getIconColor(),
                      size: 28,
                    ),
                  ),

                  if(_isOpening)
                    SizedBox(
                      height: 24,
                      width: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.file.fileName, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(
                    '${widget.file.getFileSize()} • ${DateFormat('hh:mm d-MM-yyyy').format(widget.file.uploadedAt!)}',
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            PopupMenuButton<FileAction>(
              icon: const Icon(Icons.more_vert),
              onSelected: (FileAction action) {
                _handleAction(action, context);
              },
              itemBuilder: (context) => <PopupMenuEntry<FileAction>>[
                const PopupMenuItem<FileAction>(
                  value: FileAction.share,
                  child: ListTile(
                    leading: Icon(Icons.share_outlined, size: 20),
                    title: Text('Share'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                const PopupMenuDivider(),
                const PopupMenuItem<FileAction>(
                  value: FileAction.rename,
                  child: ListTile(
                    leading: Icon(Icons.drive_file_rename_outline, size: 20),
                    title: Text('Rename'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                const PopupMenuDivider(),
                const PopupMenuItem<FileAction>(
                  value: FileAction.delete,
                  child: ListTile(
                    leading: Icon(Icons.delete_outline, color: Colors.red, size: 20),
                    title: Text('Delete', style: TextStyle(color: Colors.red)),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _handleAction(FileAction action, BuildContext context) {
    switch (action) {
      case FileAction.share:
      // Logic for sharing (Generating a temporary link)
        break;
      case FileAction.rename:
        _showRenameDialog(context);
        break;
      case FileAction.delete:
        _showDeleteConfirmation(context);
        break;
    }
  }

  void _showRenameDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rename File'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // rename logic here
              Navigator.pop(context);
            },
            child: const Text('Rename'),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete File?'),
        content: const Text('This will permanently remove the file from your vault.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // Call your ApiService.deleteFile(file.fileId) here
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

