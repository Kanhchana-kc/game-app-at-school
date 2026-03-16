import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'business_screen.dart';
import 'school_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    BusinessScreen(),
    SchoolScreen(),
  ];


  final List<Map<String, dynamic>> _drawerItems = [
    {'icon': Icons.home, 'title': 'Home'},
    {'icon': Icons.business, 'title': 'Business'},
    {'icon': Icons.school, 'title': 'School'},
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('POS Demo'),
        backgroundColor: Colors.redAccent,
        actions: [
          IconButton(
              icon: const Icon(Icons.videocam),
              onPressed: () => debugPrint('Video Cam')),
          IconButton(
              icon: const Icon(Icons.account_circle),
              onPressed: () => debugPrint('Account')),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.redAccent),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ..._drawerItems.asMap().entries.map((entry) {
              int index = entry.key;
              var item = entry.value;
              return ListTile(
                leading: Icon(item['icon']),
                title: Text(item['title']),
                selected: _selectedIndex == index,
                onTap: () {
                  Navigator.pop(context);
                  _onItemTapped(index);
                },
              );
            }).toList()
          ],
        ),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.amber,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.business), label: 'Business'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'School'),
        ],
      ),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
        onPressed: () => debugPrint("FAB Pressed"),
        child: const Icon(Icons.add),
      )
          : null,
    );
  }
}
