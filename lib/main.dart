import 'package:flutter/material.dart';
import 'package:flutter_application_1/page/beranda_page.dart';
import 'package:flutter_application_1/page/profile_page.dart';
import 'package:flutter_application_1/page/list_page.dart';
import 'package:flutter_application_1/model/profile_model.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ProfileModel profile = ProfileModel();
  int currentPage = 0;

  void handleSave(ProfileModel data) {
    setState(() {
      profile = data;
      currentPage = 2; // pindah ke Profile
    });
  }

  Widget buildPage() {
    switch (currentPage) {
      case 0:
        return BerandaPage(
          profile: profile,
          onSave: handleSave,
        );
      case 1:
        return const ListPage();
      case 2:
        return ProfilePage(profile: profile);
      default:
        return const ListPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CV App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: Scaffold(
        body: buildPage(),

        // 🔥 FIX DI SINI (hapus const di items)
        bottomNavigationBar: SalomonBottomBar(
          currentIndex: currentPage,
          onTap: (i) => setState(() => currentPage = i),
          items: [
            SalomonBottomBarItem(
              icon: const Icon(Icons.home),
              title: const Text("Beranda"),
              selectedColor: Colors.blue,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.list),
              title: const Text("Pertemuan"),
              selectedColor: Colors.orange,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.person),
              title: const Text("Profile"),
              selectedColor: Colors.green,
            ),
          ],
        ),
      ),
    );
  }
}