import 'package:flutter/cupertino.dart';

class ItemDrawer {
  final String title;
  final IconData? icon;
  final Widget? screen;
  ItemDrawer({required this.title, this.icon, this.screen});

  bool isDrawerItem() => true;
}

class Space extends ItemDrawer{
  Space(): super(title: '-----');

  @override
  isDrawerItem() {
    return false;
  }
}