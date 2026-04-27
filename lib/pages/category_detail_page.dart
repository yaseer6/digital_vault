import 'package:digital_vault/core/app_router.dart';
import 'package:digital_vault/services/api_service.dart';
import 'package:digital_vault/widgets/file_info_tile.dart';
import 'package:flutter/material.dart';
import '../models/file_model.dart';

class CategoryDetailPage extends StatefulWidget {
  final String categoryTitle;

  const CategoryDetailPage({
    super.key,
    required this.categoryTitle,
  });

  @override
  State<CategoryDetailPage> createState() => _CategoryDetailPageState();
}

class _CategoryDetailPageState extends State<CategoryDetailPage> {
  Future<List<FileModel>>? filesFuture;
  List<FileModel> files = [];

  @override
  void initState() {
    super.initState();

    filesFuture = ApiService.fetchFiles();
  }

  List<FileModel> _filterFilesByCategory(List<FileModel> allFiles, String categoryName) {
    switch(categoryName.toLowerCase()) {
      case 'images':
        return allFiles.where((file) => ['jpg', 'jpeg', 'png', 'webp', 'heic'].contains(file.fileType.toLowerCase())).toList();
      case 'videos':
        return allFiles.where((file) => ['mp4', 'mov', 'avi', 'mkv'].contains(file.fileType.toLowerCase())).toList();
      case 'documents':
        return allFiles.where((file) => ['doc', 'docx', 'xls', 'xlsx', 'pdf', 'csv', 'txt', 'zip', 'rar'].contains(file.fileType.toLowerCase())).toList();
      case 'audio':
        return allFiles.where((file) => ['mp3', 'wav', 'opus'].contains(file.fileType.toLowerCase())).toList();
      default:
        return allFiles;
    }
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: FutureBuilder(
        future: filesFuture,
        builder: (context, snapshot) {
          if(!snapshot.hasData) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }

          files = snapshot.data!;
          final List<FileModel> filteredFiles = _filterFilesByCategory(files, widget.categoryTitle);

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                backgroundColor: const Color.fromRGBO(14, 26, 59, 1.0),
                foregroundColor: Colors.white,
                floating: true,
                title: Text(widget.categoryTitle),
                actions: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.sort),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.search),
                  ),
                ],
              ),

              filteredFiles.isEmpty
                  ? _buildEmptyState(context)
                  : SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 8,),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                      childCount: filteredFiles.length,
                          (context, index) {
                        return FileInfoTile(file: filteredFiles[index],);
                      }
                  ),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: files.isEmpty? null : FloatingActionButton(
        backgroundColor: const Color.fromRGBO(30, 50, 65, 1.0),
        foregroundColor: Colors.white,
        onPressed: () {
          Navigator.pushNamed(
            context,
            AppRouter.uploadFile,
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.folder_open_outlined,
              size: 100,
              color: Colors.grey[300],
            ),
            const SizedBox(height: 16),
            Text(
              'No files in ${widget.categoryTitle}',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Upload your first file to see it here.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRouter.uploadFile,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromRGBO(30, 50, 65, 1.0),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              icon: const Icon(Icons.add),
              label: const Text('Add File'),
            ),
          ],
        ),
      ),
    );
  }
}