import 'package:digital_vault/models/file_model.dart';
import 'package:flutter/material.dart';

import 'category_tile.dart';

class CategoryList extends StatelessWidget {
  const CategoryList({ super.key });

  @override
  Widget build(BuildContext context) {
    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1,
      ),
      delegate: SliverChildListDelegate([
        const CategoryTile(
          icon: Icons.image_outlined,
          title: 'Images',
          iconColor: Color.fromRGBO(21, 21, 175, 1.0),
          backgroundColor: Color.fromRGBO(21, 21, 175, 0.05),
          category: Category.image,
        ),
        const CategoryTile(
          icon: Icons.slow_motion_video,
          title: 'Videos',
          iconColor: Color.fromRGBO(255, 110, 64, 1.0),
          backgroundColor: Color.fromRGBO(255, 110, 64, 0.05),
          category: Category.video,
        ),
        const CategoryTile(
          icon: Icons.audiotrack_outlined,
          title: 'Audio',
          iconColor: Color.fromRGBO(76, 175, 80, 1.0),
          backgroundColor: Color.fromRGBO(76, 175, 80, 0.05),
          category: Category.audio,
        ),
        const CategoryTile(
          icon: Icons.file_copy_outlined,
          title: 'Documents',
          iconColor: Color.fromRGBO(188, 47, 211, 1),
          backgroundColor: Color.fromRGBO(188, 47, 211, 0.05),
          category: Category.document,
        ),
        const CategoryTile(
          icon: Icons.file_download_outlined,
          title: 'Downloads',
          iconColor: Color.fromRGBO(244, 67, 54, 1.0),
          backgroundColor: Color.fromRGBO(244, 67, 54, 0.05),
          category: Category.download,
        ),
        const CategoryTile(
          icon: Icons.all_inbox,
          title: 'All',
          iconColor: Color.fromRGBO(139, 195, 74, 1.0),
          backgroundColor: Color.fromRGBO(139, 195, 74, 0.05),
          category: Category.all,
        ),
      ]),
    );
  }
}