import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/provider/file_provider.dart';
import 'file_info_tile.dart';

class VaultSearchDelegate extends SearchDelegate {
  final WidgetRef ref;

  VaultSearchDelegate(this.ref);

  @override
  ThemeData appBarTheme(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return theme.copyWith(
      textTheme: theme.textTheme.copyWith(
        titleLarge: const TextStyle(color: Colors.white, fontSize: 18),
      ),
    );
  }

  // 1. The "Clear" button on the right
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  // 2. The "Back" button on the left
  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        ref.read(searchProvider.notifier).state = '';
        close(context, null);
      },
    );
  }

  // 3. What is shown when the user hits "Enter"
  @override
  Widget buildResults(BuildContext context) {
    return _buildSearchResults();
  }

  // 4. What is shown while the user is typing
  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildSearchResults();
  }

  // Helper method to filter files based on the query
  Widget _buildSearchResults() {

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(searchProvider.notifier).state = query;
    });

    final filteredFiles = ref.watch(filteredFilesProvider);

    if (filteredFiles.isEmpty) {
      return const Center(child: Text("No files found"));
    }

    return ListView.builder(
      itemCount: filteredFiles.length,
      itemBuilder: (context, index) => FileInfoTile(file: filteredFiles[index]),
    );
  }
}