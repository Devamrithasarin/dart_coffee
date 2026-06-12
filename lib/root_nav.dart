//import 'package:cupfu/profile_screen.dart';
import 'package:flutter/material.dart';

import 'cartscreen.dart';
import 'favoritesscreen.dart';
import 'homescreen.dart';
import 'profile.dart';

class RootNav extends StatefulWidget {
  const RootNav({super.key});

  @override
  State<RootNav> createState() => _RootNavState();
}

class _RootNavState extends State<RootNav> {

  int index = 0;

  static const Color brown = Color(0xFF5C3C2A);
  static const Color beige = Color(0xFFEDE0D4);

  final List<Widget> pages = <Widget>[
     HomeScreen(),
    FavoritesScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: beige,

      body: IndexedStack(
        index: index,
        children: pages,
      ),

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: index,

        onTap: (i) {
          setState(() {
            index = i;
          });
        },

        selectedItemColor: brown,

        unselectedItemColor:
        brown.withOpacity(0.6),

        backgroundColor: Colors.white,

        type: BottomNavigationBarType.fixed,

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}