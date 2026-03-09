// lib/screens/settings_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/colors.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = true;
  bool _autoPlayEnabled = false;
  bool _downloadOverWifiOnly = true;
  String _selectedQuality = 'High';
  String _selectedLanguage = 'English';

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    final user = authService.currentUser;
    final username = user?['username'] ?? '@user';
    final email = user?['email'] ?? 'user@example.com';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.card,
        title: const Text(
          'Settings',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        children: [
          // Account Section
          _buildSectionHeader('ACCOUNT'),
          _buildSettingsTile(
            icon: Icons.person_outline,
            title: 'Account Information',
            subtitle: '$username • $email',
            onTap: () {
              _showAccountDetailsDialog(context, username, email);
            },
          ),
          _buildSettingsTile(
            icon: Icons.lock_outline,
            title: 'Privacy and Security',
            subtitle: 'Manage your data and privacy',
            onTap: () => _showPrivacyOptions(context),
          ),
          _buildSettingsTile(
            icon: Icons.language,
            title: 'Language',
            subtitle: _selectedLanguage,
            onTap: () => _showLanguageDialog(context),
          ),

          // Playback Section
          _buildSectionHeader('PLAYBACK'),
          _buildSwitchTile(
            icon: Icons.notifications_outlined,
            title: 'Notifications',
            subtitle: 'Get alerts about your music',
            value: _notificationsEnabled,
            onChanged: (value) {
              setState(() {
                _notificationsEnabled = value;
              });
              _showSnackBar(value ? 'Notifications enabled' : 'Notifications disabled');
            },
          ),
          _buildSwitchTile(
            icon: Icons.play_circle_outline, // <-- FIXED:代替 autoplay
            title: 'Auto-play',
            subtitle: 'Automatically play similar songs',
            value: _autoPlayEnabled,
            onChanged: (value) {
              setState(() {
                _autoPlayEnabled = value;
              });
              _showSnackBar(value ? 'Auto-play enabled' : 'Auto-play disabled');
            },
          ),
          _buildSettingsTile(
            icon: Icons.surround_sound, // <-- FIXED:代替 quality
            title: 'Audio Quality',
            subtitle: 'Streaming: $_selectedQuality',
            onTap: () => _showQualityDialog(context),
          ),
          _buildSwitchTile(
            icon: Icons.wifi,
            title: 'Download over Wi-Fi only',
            subtitle: 'Save mobile data',
            value: _downloadOverWifiOnly,
            onChanged: (value) {
              setState(() {
                _downloadOverWifiOnly = value;
              });
              _showSnackBar(value ? 'Wi-Fi only enabled' : 'Download over any network');
            },
          ),

          // Social Section
          _buildSectionHeader('SOCIAL'),
          _buildSettingsTile(
            icon: Icons.block_outlined,
            title: 'Blocked Accounts',
            subtitle: 'Manage blocked users',
            onTap: () => _showBlockedList(context),
          ),
          _buildSettingsTile(
            icon: Icons.volume_off_outlined, // <-- FIXED:代替 mute
            title: 'Muted Accounts',
            subtitle: 'Accounts you\'ve muted',
            onTap: () => _showMutedList(context),
          ),
          _buildSettingsTile(
            icon: Icons.hide_source,
            title: 'Hidden Words',
            subtitle: 'Filter content you don\'t want to see',
            onTap: () => _showHiddenWordsDialog(context),
          ),

          // About Section
          _buildSectionHeader('ABOUT'),
          _buildSettingsTile(
            icon: Icons.info_outline,
            title: 'App Version',
            subtitle: '1.0.0 (Build 2024)',
            onTap: () {
              _showSnackBar('SpotiThreads v1.0.0');
            },
          ),
          _buildSettingsTile(
            icon: Icons.description_outlined,
            title: 'Terms of Service',
            subtitle: 'Read our terms',
            onTap: () => _showTermsDialog(context),
          ),
          _buildSettingsTile(
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
            subtitle: 'How we handle your data',
            onTap: () => _showPrivacyPolicyDialog(context),
          ),

          const SizedBox(height: 20),

          // Delete Account
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextButton(
              onPressed: _showDeleteAccountConfirmation,
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                'Delete Account',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          color: AppColors.spotifyGreen,
          fontSize: 14,
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.spotifyGreen.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.spotifyGreen, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Colors.grey[400]),
      ),
      trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey[600], size: 16),
      onTap: onTap,
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.spotifyGreen.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.spotifyGreen, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Colors.grey[400]),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: AppColors.spotifyGreen,
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.spotifyGreen,
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
    );
  }

  void _showAccountDetailsDialog(BuildContext context, String username, String email) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text(
          'Account Information',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoRow('Username', username),
            const Divider(color: Colors.grey),
            _buildInfoRow('Email', email),
            const Divider(color: Colors.grey),
            _buildInfoRow('Member since', 'March 2024'),
            const Divider(color: Colors.grey),
            _buildInfoRow('Account type', 'Free'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: TextStyle(color: AppColors.spotifyGreen),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
          ),
          Text(
            value,
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }

  void _showQualityDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text(
          'Audio Quality',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('Low (24 kbps)', style: TextStyle(color: Colors.white)),
              value: 'Low',
              groupValue: _selectedQuality,
              onChanged: (value) {
                setState(() => _selectedQuality = value!);
                Navigator.pop(context);
                _showSnackBar('Quality set to Low - Saves data');
              },
              activeColor: AppColors.spotifyGreen,
            ),
            RadioListTile<String>(
              title: const Text('Normal (96 kbps)', style: TextStyle(color: Colors.white)),
              value: 'Normal',
              groupValue: _selectedQuality,
              onChanged: (value) {
                setState(() => _selectedQuality = value!);
                Navigator.pop(context);
                _showSnackBar('Quality set to Normal - Balanced');
              },
              activeColor: AppColors.spotifyGreen,
            ),
            RadioListTile<String>(
              title: const Text('High (160 kbps)', style: TextStyle(color: Colors.white)),
              value: 'High',
              groupValue: _selectedQuality,
              onChanged: (value) {
                setState(() => _selectedQuality = value!);
                Navigator.pop(context);
                _showSnackBar('Quality set to High - Best sound');
              },
              activeColor: AppColors.spotifyGreen,
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text(
          'Select Language',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('English', style: TextStyle(color: Colors.white)),
              value: 'English',
              groupValue: _selectedLanguage,
              onChanged: (value) {
                setState(() => _selectedLanguage = value!);
                Navigator.pop(context);
                _showSnackBar('Language set to English');
              },
              activeColor: AppColors.spotifyGreen,
            ),
            RadioListTile<String>(
              title: const Text('Filipino', style: TextStyle(color: Colors.white)),
              value: 'Filipino',
              groupValue: _selectedLanguage,
              onChanged: (value) {
                setState(() => _selectedLanguage = value!);
                Navigator.pop(context);
                _showSnackBar('Language set to Filipino');
              },
              activeColor: AppColors.spotifyGreen,
            ),
            RadioListTile<String>(
              title: const Text('Spanish', style: TextStyle(color: Colors.white)),
              value: 'Spanish',
              groupValue: _selectedLanguage,
              onChanged: (value) {
                setState(() => _selectedLanguage = value!);
                Navigator.pop(context);
                _showSnackBar('Language set to Spanish');
              },
              activeColor: AppColors.spotifyGreen,
            ),
          ],
        ),
      ),
    );
  }

  void _showPrivacyOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[600],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Privacy Settings',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SwitchListTile(
              title: const Text('Private Account', style: TextStyle(color: Colors.white)),
              subtitle: const Text('Only followers can see your posts', style: TextStyle(color: Colors.grey)),
              value: false,
              onChanged: (value) {
                Navigator.pop(context);
                _showSnackBar('Private account ${value ? 'enabled' : 'disabled'}');
              },
              activeColor: AppColors.spotifyGreen,
            ),
            SwitchListTile(
              title: const Text('Activity Status', style: TextStyle(color: Colors.white)),
              subtitle: const Text('Show when you\'re active', style: TextStyle(color: Colors.grey)),
              value: true,
              onChanged: (value) {
                Navigator.pop(context);
                _showSnackBar('Activity status ${value ? 'shown' : 'hidden'}');
              },
              activeColor: AppColors.spotifyGreen,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showBlockedList(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text(
          'Blocked Accounts',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'No blocked accounts',
          style: TextStyle(color: Colors.grey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: TextStyle(color: AppColors.spotifyGreen),
            ),
          ),
        ],
      ),
    );
  }

  void _showMutedList(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text(
          'Muted Accounts',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'No muted accounts',
          style: TextStyle(color: Colors.grey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: TextStyle(color: AppColors.spotifyGreen),
            ),
          ),
        ],
      ),
    );
  }

  void _showHiddenWordsDialog(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text(
          'Hidden Words',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Add words you want to hide from your feed',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Enter a word...',
                hintStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: AppColors.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                Navigator.pop(context);
                _showSnackBar('Word "${controller.text}" hidden');
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.spotifyGreen,
            ),
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showTermsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text(
          'Terms of Service',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'By using SpotiThreads, you agree to:\n\n'
              '1. Be nice to others\n'
              '2. Share music responsibly\n'
              '3. Respect copyright\n'
              '4. Have fun! 🎵',
          style: TextStyle(color: Colors.grey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'I Understand',
              style: TextStyle(color: AppColors.spotifyGreen),
            ),
          ),
        ],
      ),
    );
  }

  void _showPrivacyPolicyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text(
          'Privacy Policy',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'We value your privacy:\n\n'
              '• We only collect what\'s necessary\n'
              '• Your data is encrypted\n'
              '• No selling of personal info\n'
              '• You can delete your data anytime',
          style: TextStyle(color: Colors.grey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Got it',
              style: TextStyle(color: AppColors.spotifyGreen),
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text(
          'Delete Account',
          style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'This action is permanent. All your data will be deleted and cannot be recovered.',
          style: TextStyle(color: Colors.grey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSnackBar('Account deletion requested');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Delete Permanently'),
          ),
        ],
      ),
    );
  }
}