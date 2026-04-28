import 'package:flutter/material.dart';
import 'package:digital_vault/core/app_router.dart';
import 'package:digital_vault/services/file_provider.dart';
import 'package:digital_vault/widgets/file_info_tile.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CategoryDetailPage extends ConsumerWidget {
  final String categoryName;

  const CategoryDetailPage({
    super.key,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final files = ref.watch(categoryFilesProvider(categoryName));

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: const Color.fromRGBO(14, 26, 59, 1.0),
            foregroundColor: Colors.white,
            floating: true,
            title: Text(categoryName),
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

          files.isEmpty
              ? _buildEmptyState(context)
              : SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 8,),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                  childCount: files.length,
                      (context, index) {
                    return FileInfoTile(file: files[index],);
                  }
              ),
            ),
          ),
        ],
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
              'No files in $categoryName',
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