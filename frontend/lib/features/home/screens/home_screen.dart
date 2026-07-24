import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../feed/screens/feed_screen.dart';
import '../../search/screens/search_screen.dart';
import '../../upload/screens/upload_screen.dart';
import '../../notifications/screens/notifications_screen.dart';
import '../../profile/screens/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      const FeedScreen(),
      const SearchScreen(),
      UploadScreen(onPostUploaded: _goToFeed),
      const NotificationsScreen(),
      const ProfileScreen(),
    ];
  }

  void _goToFeed() {
    setState(() {
      _selectedIndex = 0;
    });
  }

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTabTapped,

        type: BottomNavigationBarType.fixed,

        backgroundColor: Colors.black,

        selectedItemColor: AppColors.accent,

        unselectedItemColor: Colors.grey,

        selectedFontSize: 12,
        unselectedFontSize: 12,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Feed'),

          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),

          BottomNavigationBarItem(icon: Icon(Icons.add_box), label: 'Upload'),

          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Alerts',
          ),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
