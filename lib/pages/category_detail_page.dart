import 'package:digital_vault/models/file_model.dart';
import 'package:flutter/material.dart';
import 'package:digital_vault/core/app_router.dart';
import 'package:digital_vault/services/file_provider.dart';
import 'package:digital_vault/widgets/home/file_info_tile.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CategoryDetailPage extends ConsumerStatefulWidget {
  final Category category;

  const CategoryDetailPage({
    super.key,
    required this.category,
  });

  @override
  ConsumerState<CategoryDetailPage> createState() => _CategoryDetailsPageState();
}

class _CategoryDetailsPageState extends ConsumerState<CategoryDetailPage> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String getCategoryTitle(Category category) {
    switch (category) {
      case Category.image:
        return "Images";
      case Category.video:
        return "Videos";
      case Category.audio:
        return "Audio";
      case Category.document:
        return "Documents";
      case Category.download:
        return "Downloads";
      case Category.all:
      case Category.other:
        return "All Files";
    }
  }

  @override
  Widget build(BuildContext context) {
    final files = ref.watch(filteredCategoryFilesProvider(widget.category));
    final isSearching = ref.watch(isCategorySearchbarActiveProvider);

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if(didPop) {
          ref.read(isCategorySearchbarActiveProvider.notifier).state = false;
          ref.read(searchProvider.notifier).state = '';
        }
      },
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: const Color.fromRGBO(14, 26, 59, 1.0),
              foregroundColor: Colors.white,
              floating: true,
              leading: IconButton(
                onPressed: () {
                  ref.read(isCategorySearchbarActiveProvider.notifier).state = false;
                  ref.read(searchProvider.notifier).state = '';
                  Navigator.pop(context);
                },
                icon: Icon(Icons.arrow_back),
              ),
              title: isSearching
                  ? TextField(
                controller: _searchController,
                autofocus: true,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  hintText: 'Search...',
                  // hintStyle: TextStyle(color: Colors.white60),
                  // border: InputBorder.none,
                ),
                onChanged: (val) => ref.read(searchProvider.notifier).state = val,
              )
                  : Text(getCategoryTitle(widget.category)),
              actions: [
                if(!isSearching)
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.sort),
                  ),
                IconButton(
                  onPressed: () {
                    final bool wasSearching = ref.read(isCategorySearchbarActiveProvider);
                    ref.read(isCategorySearchbarActiveProvider.notifier).state = !wasSearching;
                    if(wasSearching) {
                      _searchController.clear();
                      ref.read(searchProvider.notifier).state = '';
                    }
                  },
                  icon: isSearching? Icon(Icons.close) : Icon(Icons.search),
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
              'No files in ${getCategoryTitle(widget.category)}',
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