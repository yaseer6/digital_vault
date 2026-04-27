import 'package:digital_vault/pages/upload_file_page.dart';
import 'package:digital_vault/services/api_service.dart';
import 'package:digital_vault/widgets/home_content.dart';
import 'package:flutter/material.dart';

import '../models/file_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({ super.key });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final List<Widget> content = [HomeContent(), UploadFilePage()];
  // late final Future<List<FileModel>> filesFuture;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    // filesFuture = ApiService.fetchFiles();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          if(constraints.maxWidth > 600) {
            return const Center(child: Text('Hello to Windows'));
          }

          return content[_currentIndex];
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedFontSize: 0,
        unselectedFontSize: 0,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          const BottomNavigationBarItem(
            label: '',
            icon: Icon(Icons.home),
          ),
          const BottomNavigationBarItem(
            label: '',
            icon: Icon(Icons.drive_folder_upload),
          ),
          // BottomNavigationBarItem(
          //   label: '',
          //   icon: Icon(Icons.settings),
          // )
        ],
      ),
    );
  }
}