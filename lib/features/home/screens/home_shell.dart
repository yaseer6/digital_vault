import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../profile/screens/profile_page.dart';
import '../../trash/screens/trash_page.dart';
import '../../vault/screens/upload_file_page.dart';
import '../../vault/screens/vault_dashboard.dart';

import '../../../shared/provider/file_provider.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({ super.key });

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  Widget build(BuildContext context) {
    final currentIndex = ref.watch(navigationIndexProvider);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        if (currentIndex != 0) {
          ref.read(navigationIndexProvider.notifier).state = 0;
        } else {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        body: LayoutBuilder(
          builder: (context, constraints) {
            if(constraints.maxWidth > 600) {
              return const Center(child: Text('Hello to Windows'));
            }

            return IndexedStack(
              index: currentIndex,
              children: [
                VaultDashboard(),
                UploadFilePage(),
                TrashPage(),
                ProfilePage(),
              ],
            );
          },
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(40),
                blurRadius: 12,
                spreadRadius: 1,
                offset: Offset(0, -0.5), // top shadow effect
              ),
            ],
          ),
          child: NavigationBar(
            selectedIndex: currentIndex,
            onDestinationSelected: (index) {
              ref.read(navigationIndexProvider.notifier).state = index;
            },
            destinations: [
              const NavigationDestination(
                label: '',
                icon: Icon(Icons.home),
              ),
              const NavigationDestination(
                label: '',
                icon: Icon(Icons.drive_folder_upload),
              ),
              const NavigationDestination(
                label: '',
                icon: Icon(Icons.restore_from_trash_outlined),
              ),
              const NavigationDestination(
                label: '',
                icon: Icon(Icons.person_outlined),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
