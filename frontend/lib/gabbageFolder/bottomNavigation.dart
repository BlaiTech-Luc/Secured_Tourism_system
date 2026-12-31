import 'package:flutter/material.dart';


class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        body: TabBarView(
          children: [
            Center(
              child: Tab(
                icon: Icon(Icons.home),
                text: 'Home',
              ),
            ),
            Center(
              child: Tab(
                icon: Icon(Icons.search),
                text: 'Search',
              ),
            ),
            Center(
              child: Tab(
                icon: Icon(Icons.person),
                text: 'Profile',
              ),
            ),
            Center(
              child: Tab(
                icon: Icon(Icons.settings),
                text: 'Settings',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

