import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/provider/file_provider.dart';
import 'file_info_tile.dart';

class RecentsList extends ConsumerWidget {
  const RecentsList({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filesAsync = ref.watch(recentFilesProvider);

    return filesAsync.when(
      loading: () => const SliverToBoxAdapter(
        child: LinearProgressIndicator(),
      ),
      error: (err, stack) => SliverToBoxAdapter(child: Text('Error: $err')),
      data: (files) => SliverList(
        delegate: SliverChildBuilderDelegate(
          childCount: files.length,
              (context, index) {
            return FileInfoTile(file: files[index],);
          },
        ),
      ),
    );
  }
}