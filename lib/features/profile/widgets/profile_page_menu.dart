import 'package:flutter/material.dart';

import '../widgets/profile_page_menu_item.dart';

class ProfilePageMenu extends StatelessWidget {
  const ProfilePageMenu({super.key});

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

          const ProfilePageMenuItem(
            icon: Icons.edit_outlined,
            title: 'Edit Profile',
          ),

          const Divider(thickness: 0.5,height: 0,),

          const ProfilePageMenuItem(
            icon: Icons.lock,
            title: 'Add Pin',
          ),

          const Divider(thickness: 0.5,height: 0,),

          const ProfilePageMenuItem(
            icon: Icons.settings_outlined,
            title: 'Settings',
          ),

          const Divider(thickness: 0.5,height: 0,),

          const ProfilePageMenuItem(
            icon: Icons.person_add_sharp,
            title: 'Invite a friend',
          ),

          const Divider(thickness: 0.5,height: 0,),

          const ProfilePageMenuItem(
            icon: Icons.logout,
            title: 'Logout',
            arrowIcon: false,
            iconColor: Colors.red,
            titleColor: Colors.red,
          ),
        ],
      ),
    );
  }
}
