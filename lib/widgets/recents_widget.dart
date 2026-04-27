import 'package:digital_vault/services/api_service.dart';
import 'package:digital_vault/widgets/file_info_tile.dart';
import 'package:flutter/material.dart';


class RecentsWidget extends StatelessWidget {

  const RecentsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: ApiService().getRecentFiles(),
      builder: (context, snapshot) {
        if(!snapshot.hasData) {
          return SliverToBoxAdapter(
            child: LinearProgressIndicator(),
          );
        }

        final files = snapshot.data!;

        return SliverList(
          delegate: SliverChildBuilderDelegate(
            childCount: files.length,
                (context, index) {
              return FileInfoTile(file: files[index],);
            },
          ),
        );
      }
    );
  }
}