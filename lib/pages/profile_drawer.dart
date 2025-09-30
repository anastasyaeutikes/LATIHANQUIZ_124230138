import 'package:flutter/material.dart';
import 'package:latihankuis/pages/login_page.dart';

class ProfileDrawer extends StatelessWidget {
  final String username;

  const ProfileDrawer({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 250,
      backgroundColor: Colors.brown.shade700,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 🔹 Foto Profil
            const SizedBox(height: 30),
            CircleAvatar(
              radius: 45,
              backgroundColor: Colors.grey.shade300,
              backgroundImage: NetworkImage(
                'https://i.pinimg.com/736x/2b/d3/12/2bd312f558fb3b1e2a5575ab82a4af1d.jpg', // contoh avatar
              ),
            ),

            const SizedBox(height: 15),
            Text(
              username,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Divider(
              color: Colors.white54,
              height: 30,
              indent: 20,
              endIndent: 20,
            ),

            // 🔹 Menu di Sidebar
            ListTile(
              leading: const Icon(Icons.home, color: Colors.white),
              title: const Text(
                "Beranda",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.redAccent),
              title: const Text(
                "Logout",
                style: TextStyle(color: Colors.redAccent),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                  (route) => false,
                );
              },
            ),

            const Spacer(),
            const Padding(
              padding: EdgeInsets.only(bottom: 15.0),
              child: Text(
                "© 2025 My Movie App",
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
