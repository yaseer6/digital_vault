import 'package:digital_vault/widgets/recents_widget.dart';
import 'package:digital_vault/widgets/storage_bar.dart';
import 'package:flutter/material.dart';

import 'category_widget.dart';

class HomeContent extends StatelessWidget {

  const HomeContent({super.key,});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Container(
            decoration: BoxDecoration(
                gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color.fromRGBO(41, 70, 96, 1.0),
                      Color.fromRGBO(30, 50, 65, 1.0),
                      Color.fromRGBO(14, 26, 59, 1.0),
                    ]
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(25),
                )
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    _buildHeader(),
                    SizedBox(height: 12,),
                    StorageBar(),
                    SizedBox(height: 8,),
                  ],
                ),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverToBoxAdapter(
            child: const Text(
              'Category',
              style: TextStyle(
                color: Color.fromRGBO(117, 117, 117, 1),
                fontSize: 16,
              ),
            ),
          ),
        ),
        const SliverPadding(
          padding: EdgeInsets.symmetric(
            horizontal: 16,
          ),
          sliver: CategoryWidget(),
        ),
        const SliverPadding(
          padding: EdgeInsets.all(16.0),
          sliver: SliverToBoxAdapter(
            child: Text(
              'Recent',
              style: TextStyle(color: Color.fromRGBO(117, 117, 117, 1), fontSize: 16),
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.symmetric(
            horizontal: 12,
          ),
          sliver: RecentsWidget(),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const Text.rich(
          TextSpan(
              text: 'Hello\n',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
              ),
              children: [
                TextSpan(
                    text: 'Paul Ragnor', // username
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    )
                ),
              ]
          ),
        ),
        const Spacer(),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.search),
          color: Colors.white,
          iconSize: 28,
        ),
      ],
    );
  }
}