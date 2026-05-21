import 'package:flutter/material.dart';

class ProfilePageMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool arrowIcon;
  final Color iconColor;
  final Color titleColor;

  const ProfilePageMenuItem({
    super.key,
    required this.icon,
    required this.title,
    this.arrowIcon = true,
    this.iconColor = const Color.fromRGBO(0, 0, 200, 1.0),
    this.titleColor = const Color.fromRGBO(0, 0, 0, 1),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: 20.0,
          vertical: 10.0
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: iconColor,
          ),
          SizedBox(width: 20),
          Text(
            title,
            style: TextStyle(
              color: titleColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          Spacer(),
          IconButton(
            onPressed: () {},
            icon: arrowIcon ? Icon(Icons.arrow_forward_ios) : Icon(null),
            iconSize: 16,
          ),
        ],
      ),
    );
  }
}