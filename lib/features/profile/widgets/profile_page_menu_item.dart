import 'package:flutter/material.dart';

class ProfilePageMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool arrowIcon;
  final Color iconColor;
  final Color textColor;
  final VoidCallback onTrailingPressed;

  const ProfilePageMenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTrailingPressed,
    this.arrowIcon = true,
    this.iconColor = const Color.fromRGBO(0, 0, 200, 1.0),
    this.textColor = const Color.fromRGBO(0, 0, 0, 1),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: 20.0,
          vertical: 10.0
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: iconColor,
        ),
        title: Text(
          title,
        ),
        textColor: textColor,
        trailing: !arrowIcon
            ? null
            : IconButton(
              onPressed: onTrailingPressed,
              icon: Icon(Icons.keyboard_arrow_right_outlined),
            ),
      ),
    );
  }
}