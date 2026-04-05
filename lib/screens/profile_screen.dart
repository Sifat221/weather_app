import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F6FB),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 30),

              // 👤 Profile avatar
              const CircleAvatar(
                radius: 45,
                backgroundColor: Color(0xff1E69DE),
                child: Icon(
                  Icons.person,
                  size: 50,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 15),

              // 👤 Name
              const Text(
                "User Name",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              // 📧 Email
              const Text(
                "user@email.com",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 30),

              // ⚙️ Options
              _profileTile(Icons.location_on_outlined, "Saved Locations"),
              _profileTile(Icons.settings_outlined, "Settings"),
              _profileTile(Icons.help_outline, "Help & Support"),
              _profileTile(Icons.logout, "Logout"),
            ],
          ),
        ),
      ),

      // 👤 Profile active
      bottomNavigationBar: const BottomNav(currentIndex: 4),
    );
  }

  static Widget _profileTile(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey.shade700),
          const SizedBox(width: 14),
          Text(
            title,
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
