import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(
              child: Container(color: Colors.blue,),
            ),
            title: Text('UserName'),
            subtitle: Text('user.email@email.com'),
            trailing: Icon(Icons.keyboard_arrow_right_outlined),
          ),
        ],
      ),
    );
  }
}
