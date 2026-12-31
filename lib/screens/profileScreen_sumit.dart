import 'package:flutter/material.dart';

/// Profile screen UI for NomMetric.
///
/// UI only: placeholder user details are passed through the constructor and
/// the option tiles only fire the optional callbacks. No backend or
/// Firebase logic is included.
class ProfileScreenSumit extends StatelessWidget {
  final String userName;
  final String userEmail;
  final VoidCallback? onEditProfileTap;
  final VoidCallback? onSettingsTap;
  final VoidCallback? onLogoutTap;

  const ProfileScreenSumit({
    super.key,
    this.userName = 'Your Name',
    this.userEmail = 'your.email@example.com',
    this.onEditProfileTap,
    this.onSettingsTap,
    this.onLogoutTap,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        children: [
          const CircleAvatar(
            radius: 48,
            child: Icon(Icons.person, size: 48),
          ),
          const SizedBox(height: 16),
          Text(
            userName,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            userEmail,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 32),
          Card(
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.edit_outlined),
                  title: const Text('Edit Profile'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: onEditProfileTap,
                ),
                const Divider(height: 1, indent: 56),
                ListTile(
                  leading: const Icon(Icons.settings_outlined),
                  title: const Text('Settings'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: onSettingsTap,
                ),
                const Divider(height: 1, indent: 56),
                ListTile(
                  leading: Icon(Icons.logout, color: Colors.red.shade700),
                  title: Text(
                    'Logout',
                    style: TextStyle(color: Colors.red.shade700),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: onLogoutTap,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
