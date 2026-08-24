import 'package:flutter/material.dart';
import 'package:plants_app/src/modules/home/home_screen.dart';
import 'package:plants_app/src/modules/notification/notification_screen.dart';
import 'package:plants_app/src/modules/profile/profile_screen.dart';
import 'package:plants_app/src/modules/search/search_screen.dart';

class MainScreen extends StatefulWidget {
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>{
  int currentIndex = 0;

  final List<Widget> screens = [
    HomeScreen(),
    SearchScreen(),
    NotificationScreen(),
    ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,

        onTap: (index){
          setState(() {
            currentIndex = index;
          });
        },

        selectedItemColor: Colors.green,

        unselectedItemColor: Colors.grey,
        items: const [

          BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
          ),

          BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: "Search",
          ),

          BottomNavigationBarItem(
              icon: Icon(Icons.notifications),
              label: "Notification",
          ),

          BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile",
          ),
        ],
      ),
    );
  }
}