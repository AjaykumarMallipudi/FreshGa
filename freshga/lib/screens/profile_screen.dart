import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color themeGreen = const Color(0xFF7CC043);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Profile',
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile picture
            Stack(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: themeGreen.withOpacity(0.1),
                  backgroundImage: const AssetImage('assets/img/profile.jpg'),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      color: themeGreen,
                      shape: BoxShape.circle,
                    ),
                    /*child: IconButton(
                      icon:
                          const Icon(Icons.edit, color: Colors.white, size: 18),
                      onClick: () {},
                    ),*/
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),

            // User name
            Text("Ajay Kumar",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: themeGreen)),
            const SizedBox(height: 5),
            const Text("Vijayawada, Andhra Pradesh",
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),

            // Contact info cards
            _infoTile(Icons.email_outlined, "ajay@example.com"),
            _infoTile(Icons.phone_outlined, "+91 98765 43210"),
            const SizedBox(height: 20),

            // Action section
            _optionTile(Icons.shopping_bag_outlined, "My Orders", themeGreen),
            _optionTile(Icons.favorite_outline, "Favorites", themeGreen),
            _optionTile(Icons.settings_outlined, "Settings", themeGreen),
            _optionTile(Icons.help_outline, "Help & Support", themeGreen),
            const Divider(height: 30),
            _optionTile(Icons.logout, "Logout", Colors.redAccent),
          ],
        ),
      ),
    );
  }

  // Info row (email, phone)
  Widget _infoTile(IconData icon, String text) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey.shade700),
          const SizedBox(width: 10),
          Expanded(
              child: Text(text,
                  style: const TextStyle(fontSize: 15, color: Colors.black87))),
        ],
      ),
    );
  }

  // Option list (Orders, Favorites, etc.)
  Widget _optionTile(IconData icon, String title, Color color) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title,
          style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
      onTap: () {},
    );
  }
}
