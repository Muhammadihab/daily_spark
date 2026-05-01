import 'package:daily_spark/screens/categoriesscreen.dart';
import 'package:daily_spark/screens/homescreen.dart';
import 'package:daily_spark/screens/random_meal_screen.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // الشاشات اللي بيتنقل بينها الـ Bottom Nav
  final List<Widget> _screens = [
    const HomeScreen(),
    const CategoriesScreen(),
    const RandomMealScreen() // شاشة الـ AI مؤقتاً
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Category',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.smart_toy),
            label: 'AI feature',
          ),
        ],
      ),
    );
  }
}
