import 'package:flutter/material.dart';

import 'board_screen.dart';
import 'courses_screen.dart';
import 'priority_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  static const _titles = ['Papan Tugas', 'Prioritas', 'Mata Kuliah'];
  static const _screens = [BoardScreen(), PriorityScreen(), CoursesScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_index])),
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.view_column_outlined), label: 'Papan'),
          NavigationDestination(icon: Icon(Icons.flag_outlined), label: 'Prioritas'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), label: 'Mata Kuliah'),
        ],
      ),
    );
  }
}
