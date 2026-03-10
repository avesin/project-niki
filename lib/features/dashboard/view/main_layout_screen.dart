import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:niki/core/auth/auth_provider.dart';
import 'package:niki/core/constants/app_colors.dart';
import 'package:niki/features/module/comedy_lab/view/add_comedy_bottom_sheet.dart';
import 'package:niki/features/module/storyworthy/view/add_story_bottom_sheet.dart';
import 'package:niki/features/module/storyworthy/view/story_view.dart';
import 'package:niki/features/stat/view/stats_screen.dart';
import 'package:niki/features/timeline/view/timeline_screen.dart';
import 'package:niki/shared/models/item_drawer.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';

class MainLayoutScreen extends ConsumerStatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  ConsumerState<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends ConsumerState<MainLayoutScreen> {
  int _selectedIndex = 0;

  final GlobalKey<ScaffoldState> _innerScaffoldKey = GlobalKey<ScaffoldState>();

  final List<ItemDrawer> items = [
    ItemDrawer(
        title: 'Timeline (All)',
        icon: Icons.timeline,
        screen: const TimelineScreen()),
    ItemDrawer(
        title: 'Stats',
        icon: Icons.graphic_eq_rounded,
        screen: const StatsScreen()),
    Space(),
    ItemDrawer(
        title: 'Comedy Lab',
        icon: Icons.theater_comedy,
        screen: const Center(child: Text('Comedy Lab 🎭'))),
    ItemDrawer(
        title: 'Story worthy',
        icon: Icons.menu_book,
        screen: const StoryScreen()),
    ItemDrawer(
        title: 'Mind Journal',
        icon: Icons.psychology,
        screen: const Center(child: Text('Mind Journal 🧠'))),
    Space(),
    ItemDrawer(
        title: 'Settings',
        icon: Icons.graphic_eq_rounded,
        screen: const Center(child: Text('Settings ⚙️')))
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(items[_selectedIndex].title),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            if (_innerScaffoldKey.currentState?.isDrawerOpen == true) {
              _innerScaffoldKey.currentState?.closeDrawer();
            } else {
              _innerScaffoldKey.currentState?.openDrawer();
            }
          },
        ),
      ),
      body: Scaffold(
        key: _innerScaffoldKey,
        drawer: Drawer(
          child: ListView(
            children: [
              for (int i = 0; i < items.length; i++)
                if (!items[i].isDrawerItem())
                  const Divider()
                else
                  _buildDrawerItem(
                    icon: items[i].icon ?? Icons.menu,
                    title: items[i].title,
                    index: i,
                  ),
              ListTile(
                leading: const Icon(Icons.logout, color: AppColors.red),
                title: const Text('Logout',
                    style: TextStyle(color: AppColors.red)),
                onTap: () {
                  Navigator.pop(context);
                  ref.read(authRepositoryProvider).signOut();
                },
              ),
            ],
          ),
        ),
        body: IndexedStack(
            index: _selectedIndex,
            children:
                items.map((item) => item.screen ?? const SizedBox()).toList()),
      ),
      floatingActionButton: _selectedIndex < 7 ? SpeedDial(
          children: [
            SpeedDialChild(
              shape: const CircleBorder(),
              child: Icon(Icons.theater_comedy),
              backgroundColor: AppColors.red,
              foregroundColor: AppColors.white,
              label: 'Comedy Lab',
              onTap: (){
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  builder: (context) => const AddComedyBottomSheet(),
                );
              }
            ),
            SpeedDialChild(
              shape: const CircleBorder(),
              child: Icon(Icons.menu_book),
              backgroundColor: AppColors.purple,
              foregroundColor: AppColors.white,
              label: 'Story worthy',
              onTap: (){
                _selectedIndex = 3;
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  builder: (context) => const AddStoryBottomSheet(),
                );
              }
            ),
            SpeedDialChild(
              shape: const CircleBorder(),
              child: Icon(Icons.psychology),
              backgroundColor: AppColors.blue,
              foregroundColor: AppColors.white,
              label: 'Mind Journal',
            )
          ],
          icon: Icons.add,
          activeIcon: Icons.close) : null,
    );
  }

  Widget _buildDrawerItem(
      {required IconData icon, required String title, required int index}) {
    final bool isSelected = _selectedIndex == index;

    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? AppColors.primary : null,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isSelected ? AppColors.primary : null,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      selectedTileColor: AppColors.primary.withValues(alpha: 0.1),
      onTap: () => _onItemTapped(index),
    );
  }
}
