import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'page/dashboard_page.dart';
import 'page/profile_page.dart';

void main() => runApp(const UtsApp());

class UtsApp extends StatelessWidget {
  const UtsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true, 
        colorSchemeSeed: const Color(0xFF4A89F0)
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  // Data Profil kosong di awal (reset jika refresh/restart)
  Map<String, String> profileData = {}; 

  void _updateProfile(Map<String, String> newData) {
    setState(() {
      profileData.addAll(newData);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: [
        DashboardPage(onDataSaved: _updateProfile, currentData: profileData),
        ProfilePage(userData: profileData),
      ]),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white, 
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)]
        ),
        child: SalomonBottomBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          items: [
            SalomonBottomBarItem(
              icon: const Icon(Icons.home_rounded), 
              title: const Text("Beranda"), 
              selectedColor: const Color(0xFF4A89F0)
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.person_rounded), 
              title: const Text("Profile"), 
              selectedColor: Colors.indigo
            ),
          ],
        ),
      ),
    );
  }
}