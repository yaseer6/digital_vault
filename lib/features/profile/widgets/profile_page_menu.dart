import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/providers/auth_provider.dart';
import '../widgets/profile_page_menu_item.dart';

class ProfilePageMenu extends StatelessWidget {
  final WidgetRef ref;

  const ProfilePageMenu({
    super.key,
    required this.ref,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: const Color.fromRGBO(0, 0, 0, 0.08), blurRadius: 10)],
      ),
      child: Column(
        children: [

          ProfilePageMenuItem(
            icon: Icons.edit_outlined,
            title: 'Edit profile',
            onTrailingPressed: () {},
          ),

          const Divider(thickness: 0.5,height: 0,),

          ProfilePageMenuItem(
            icon: Icons.lock,
            title: 'Change password',
            onTrailingPressed: () {},
          ),

          const Divider(thickness: 0.5,height: 0,),

          ProfilePageMenuItem(
            icon: Icons.settings_outlined,
            title: 'Settings',
            onTrailingPressed: () {},
          ),

          const Divider(thickness: 0.5,height: 0,),

          ProfilePageMenuItem(
            icon: Icons.person_add_sharp,
            title: 'Invite a friend',
            onTrailingPressed: () {},
          ),

          const Divider(thickness: 0.5,height: 0,),

          ProfilePageMenuItem(
            icon: Icons.logout,
            title: 'Logout',
            arrowIcon: false,
            iconColor: Colors.red,
            textColor: Colors.red,
            onTrailingPressed: () {
              ref.read(authProvider.notifier).logout();
            },
          ),
        ],
      ),
    );
  }
}
