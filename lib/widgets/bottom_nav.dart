import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/map_screen.dart';
import '../screens/search_screen.dart';
import '../screens/favorite_screen.dart';
import '../screens/profile_screen.dart';



class BottomNav extends StatelessWidget {
  final int currentIndex;

  const BottomNav({super.key, required this.currentIndex});

  void _go(BuildContext context, Widget page) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 10),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // 🏠 HOME (index 0)
              IconButton(
                icon: Icon(
                  Icons.home_outlined,
                  color: currentIndex == 0
                      ? const Color(0xff1E69DE)
                      : Colors.grey,
                ),
                onPressed: () {
                  _go(context, const HomeScreen());
                },
              ),

              // 🗺 MAP (index 1) ✅ HOME-এর পরেই
              IconButton(
                icon: Icon(
                  Icons.map_outlined,
                  color: currentIndex == 1
                      ? const Color(0xff1E69DE)
                      : Colors.grey,
                ),
                onPressed: () {
                  _go(context, const MapScreen());
                },
              ),

              const SizedBox(width: 40),

              // ❤️ FAVORITE (index 3 – placeholder)
              IconButton(
                icon: const Icon(Icons.favorite_border, color: Colors.grey),
                onPressed: () {
                  _go(context, const FavoriteScreen());
                },

              ),

              // 👤 PROFILE (index 4 – placeholder)
              IconButton(
                icon: const Icon(Icons.person_outline, color: Colors.grey),
                onPressed: () {
                  _go(context, const ProfileScreen());
                },

              ),
            ],
          ),

          // 🔍 SEARCH (index 2 – center button)
          Positioned(
            top: -20,
            child: GestureDetector(
              onTap: () {
                _go(context, const SearchScreen());
              },
              child: Container(
                width: 60,
                height: 60,
                decoration: const BoxDecoration(
                  color: Color(0xff1E69DE),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.search, color: Colors.white, size: 28),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
