import 'package:flutter/material.dart';
import '../services/auth_service.dart';

/// Custom navigation drawer for the app
/// Provides access to main sections: Boards, Profile, Settings
class CustomDrawer extends StatelessWidget {
  const CustomDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final user = authService.currentUser;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Drawer header
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Theme.of(context).primaryColor,
                  Theme.of(context).primaryColor.withOpacity(0.7),
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 32,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  user?.displayName ?? user?.email ?? 'User',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  user?.email ?? '',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          
          // Message Boards
          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text('Message Boards'),
            onTap: () {
              Navigator.pop(context); // Close drawer
              // If not on boards screen, navigate to it
              Navigator.pushReplacementNamed(context, '/boards');
            },
          ),
          
          // Profile
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profile'),
            onTap: () {
              Navigator.pop(context); // Close drawer
              Navigator.pushNamed(context, '/profile');
            },
          ),
          
          // Settings
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            onTap: () {
              Navigator.pop(context); // Close drawer
              Navigator.pushNamed(context, '/settings');
            },
          ),
          
          const Divider(),
          
          // Help/About section
          ListTile(
            leading: const Icon(Icons.help_outline),
            title: const Text('About'),
            onTap: () {
              Navigator.pop(context);
              showAboutDialog(
                context: context,
                applicationName: 'Message Board App',
                applicationVersion: '1.0.0',
                applicationIcon: const Icon(Icons.forum, size: 48, color: Colors.blue),
                children: [
                  const Text('A Flutter message board application with Firebase backend.'),
                  const SizedBox(height: 8),
                  const Text('CSC 4360 - Homework 02'),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
