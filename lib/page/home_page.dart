import 'package:flutter/material.dart';
import 'package:flutter_application_1/page/list_page.dart';
import 'package:flutter_application_1/page/profile_page.dart';
import 'package:flutter_application_1/model/profile_model.dart';

class HomePage extends StatefulWidget {
  final ProfileModel profile;

  const HomePage({super.key, required this.profile});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const ListPage(),
      ProfilePage(profile: widget.profile), // ✅ kirim data
    ];

    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        selectedItemColor: Colors.blueAccent,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: "Pertemuan",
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