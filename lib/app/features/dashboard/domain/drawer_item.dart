import 'package:flutter/cupertino.dart';

class DrawerItem {
  final String title;
  final IconData iconData;
  final void Function() onTap;
  final int badgeCount;

  DrawerItem({
    required this.title,
    required this.iconData,
    required this.onTap,
    this.badgeCount = 0,
  });
}
