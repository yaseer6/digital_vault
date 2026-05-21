import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../widgets/profile_page_menu.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              // user profile pic

              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 80,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color.fromRGBO(38, 38, 186, 1.0),
                    ),
                    child: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.edit_outlined,),
                        color: Colors.white
                    ),
                  ),
                ],
              ),

              // user name

              Text(
                'username',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
              ),

              // user email

              Container(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                decoration: BoxDecoration(
                  color: Color.fromRGBO(174, 192, 239, 1.0),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'user.email@email.com',
                  style: TextStyle(color: Color.fromRGBO(18, 18, 165, 1.0)),
                ),
              ),

              //profile_page_menu

              ProfilePageMenu(ref: ref,),
            ],
          ),
        ),
      ),
    );
  }
}

