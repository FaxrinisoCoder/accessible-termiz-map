import 'package:flutter/material.dart';

import 'about_app_screen.dart';
import 'saved_places_screen.dart';
import 'settings_screen.dart';
import 'help_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),
      appBar: AppBar(
        title: const Text('Profil'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Column(
              children: [
                CircleAvatar(
                  radius: 38,
                  backgroundColor: Colors.blue,
                  child: Icon(Icons.person, size: 42, color: Colors.white),
                ),
                SizedBox(height: 14),
                Text(
                  'Foydalanuvchi',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 6),
                Text(
                  'Nogironlar uchun qulay muhit loyihasi ishtirokchisi',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _profileTile(
            context,
            icon: Icons.info_outline,
            title: 'Ilova haqida',
            page: const AboutAppScreen(),
          ),
          _profileTile(
            context,
            icon: Icons.favorite_border,
            title: 'Saqlangan obyektlar',
            page: const SavedPlacesScreen(),
          ),
          _profileTile(
            context,
            icon: Icons.settings_outlined,
            title: 'Sozlamalar',
            page: const SettingsScreen(),
          ),
          _profileTile(
            context,
            icon: Icons.help_outline,
            title: 'Yordam',
            page: const HelpScreen(),
          ),
        ],
      ),
    );
  }

  Widget _profileTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Widget page,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        },
        leading: Icon(icon, color: Colors.blue),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
      ),
    );
  }
}
