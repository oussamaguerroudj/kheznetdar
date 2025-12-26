import 'package:flutter/material.dart';
import 'package:kheznetdar/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:kheznetdar/shared/styles/app_colors.dart';
import 'package:kheznetdar/shared/styles/app_text_styles.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _biometricEnabled = false;
  String _selectedCurrency = 'DZD';
  String _selectedLanguage = 'Arabic';

  final List<String> _currencies = ['DZD', 'USD', 'EUR'];
  final List<String> _languages = ['Arabic', 'French', 'English'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Section
            _buildSectionHeader('Profile'),
            _buildSettingsCard([
              _buildSettingsItem(
                icon: Icons.person_outline,
                title: 'Edit Profile',
                subtitle: 'Update personal information',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const EditProfileScreen(),
                    ),
                  );
                },
              ),
              _buildDivider(),
              _buildSettingsItem(
                icon: Icons.family_restroom,
                title: 'Family Settings',
                subtitle: 'Manage family members',
                onTap: () {
                  // Navigate to family settings
                },
              ),
            ]),
            const SizedBox(height: 24),

            // Preferences
            _buildSectionHeader('Preferences'),
            _buildSettingsCard([
              _buildSettingsItem(
                icon: Icons.language,
                title: 'Language',
                subtitle: _selectedLanguage,
                trailing: DropdownButton<String>(
                  value: _selectedLanguage,
                  items: _languages.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedLanguage = newValue!;
                    });
                  },
                  underline: const SizedBox(),
                ),
                onTap: null,
              ),
              _buildDivider(),
              _buildSettingsItem(
                icon: Icons.currency_exchange,
                title: 'Currency',
                subtitle: _selectedCurrency,
                trailing: DropdownButton<String>(
                  value: _selectedCurrency,
                  items: _currencies.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedCurrency = newValue!;
                    });
                  },
                  underline: const SizedBox(),
                ),
                onTap: null,
              ),
            ]),
            const SizedBox(height: 24),

            // Notifications
            _buildSectionHeader('Notifications'),
            _buildSettingsCard([
              _buildSwitchItem(
                icon: Icons.notifications_active,
                title: 'Push Notifications',
                subtitle: 'Receive app notifications',
                value: _notificationsEnabled,
                onChanged: (value) {
                  setState(() {
                    _notificationsEnabled = value;
                  });
                },
              ),
              _buildDivider(),
              _buildSettingsItem(
                icon: Icons.email_outlined,
                title: 'Email Notifications',
                subtitle: 'Manage email preferences',
                onTap: () {
                  _showEmailPreferencesDialog();
                },
              ),
            ]),
            const SizedBox(height: 24),

            // Security
            _buildSectionHeader('Security'),
            _buildSettingsCard([
              _buildSwitchItem(
                icon: Icons.fingerprint,
                title: 'Biometric Login',
                subtitle: 'Use fingerprint or face ID',
                value: _biometricEnabled,
                onChanged: (value) {
                  setState(() {
                    _biometricEnabled = value;
                  });
                },
              ),
              _buildDivider(),
              _buildSettingsItem(
                icon: Icons.lock_outline,
                title: 'Change Password',
                subtitle: 'Update your password',
                onTap: () {
                  _showChangePasswordDialog();
                },
              ),
            ]),
            const SizedBox(height: 24),

            // Data Management
            _buildSectionHeader('Data Management'),
            _buildSettingsCard([
              _buildSettingsItem(
                icon: Icons.backup,
                title: 'Backup Data',
                subtitle: 'Save to cloud storage',
                onTap: () {
                  _showBackupOptions();
                },
              ),
              _buildDivider(),
              _buildSettingsItem(
                icon: Icons.download,
                title: 'Export Data',
                subtitle: 'Download as CSV or PDF',
                onTap: () {
                  _exportData();
                },
              ),
              _buildDivider(),
              _buildSettingsItem(
                icon: Icons.delete_outline,
                title: 'Clear Data',
                subtitle: 'Reset all app data',
                onTap: () {
                  _showClearDataDialog();
                },
                isDestructive: true,
              ),
            ]),
            const SizedBox(height: 24),

            // Support
            _buildSectionHeader('Support'),
            _buildSettingsCard([
              _buildSettingsItem(
                icon: Icons.help_outline,
                title: 'Help & Support',
                subtitle: 'Get help with the app',
                onTap: () {
                  _contactSupport();
                },
              ),
              _buildDivider(),
              _buildSettingsItem(
                icon: Icons.description,
                title: 'Terms & Conditions',
                subtitle: 'View app policies',
                onTap: () {
                  _showTermsAndConditions();
                },
              ),
              _buildDivider(),
              _buildSettingsItem(
                icon: Icons.security,
                title: 'Privacy Policy',
                subtitle: 'How we protect your data',
                onTap: () {
                  _showPrivacyPolicy();
                },
              ),
            ]),
            const SizedBox(height: 32),

            // App Info
            _buildAppInfo(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: AppTextStyles.headlineSmall.copyWith(fontSize: 18),
      ),
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(children: children),
      ),
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
    Widget? trailing,
    bool isDestructive = false,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isDestructive ? AppColors.error : AppColors.primary,
      ),
      title: Text(
        title,
        style: AppTextStyles.bodyMedium.copyWith(
          color: isDestructive ? AppColors.error : AppColors.onSurface,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: AppTextStyles.bodySmall.copyWith(
          color: AppColors.onSurfaceVariant,
        ),
      ),
      trailing: trailing ?? const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  Widget _buildSwitchItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(
        title,
        style: AppTextStyles.bodyMedium,
      ),
      subtitle: Text(
        subtitle,
        style: AppTextStyles.bodySmall.copyWith(
          color: AppColors.onSurfaceVariant,
        ),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: AppColors.primary,
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(
      height: 1,
      color: AppColors.background,
    );
  }

  Widget _buildAppInfo() {
    return Center(
      child: Column(
        children: [
          Text(
            'KheznetDar',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Version 1.0.0',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Build 2024.01.01',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  void _showEmailPreferencesDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Email Preferences'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildEmailPreferenceSwitch('Transaction alerts', true),
            _buildEmailPreferenceSwitch('Budget updates', true),
            _buildEmailPreferenceSwitch('Savings goals progress', false),
            _buildEmailPreferenceSwitch('Weekly reports', true),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmailPreferenceSwitch(String title, bool value) {
    return ListTile(
      title: Text(title),
      trailing: Switch(
        value: value,
        onChanged: (newValue) {},
        activeColor: AppColors.primary,
      ),
    );
  }

  void _showChangePasswordDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change Password'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Current Password',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'New Password',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Confirm New Password',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _showBackupOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.cloud_upload),
              title: const Text('Backup to Cloud'),
              subtitle: const Text('Automatically backup your data'),
              onTap: () {
                Navigator.pop(context);
                _performCloudBackup();
              },
            ),
            ListTile(
              leading: const Icon(Icons.sd_storage),
              title: const Text('Local Backup'),
              subtitle: const Text('Save backup file to device'),
              onTap: () {
                Navigator.pop(context);
                _performLocalBackup();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _exportData() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.table_chart),
              title: const Text('Export as CSV'),
              subtitle: const Text('Spreadsheet format'),
              onTap: () {
                Navigator.pop(context);
                _exportAsCSV();
              },
            ),
            ListTile(
              leading: const Icon(Icons.picture_as_pdf),
              title: const Text('Export as PDF'),
              subtitle: const Text('Document format'),
              onTap: () {
                Navigator.pop(context);
                _exportAsPDF();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showClearDataDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Data'),
        content: const Text(
          'This will permanently delete all your transactions, budgets, and goals. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _clearAllData();
            },
            child: const Text(
              'Clear Data',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  void _contactSupport() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening support...')),
    );
  }

  void _showTermsAndConditions() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening Terms & Conditions...')),
    );
  }

  void _showPrivacyPolicy() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening Privacy Policy...')),
    );
  }

  void _performCloudBackup() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Backing up to cloud...')),
    );
  }

  void _performLocalBackup() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Creating local backup...')),
    );
  }

  void _exportAsCSV() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Exporting as CSV...')),
    );
  }

  void _exportAsPDF() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Exporting as PDF...')),
    );
  }

  void _clearAllData() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Clearing all data...')),
    );
  }
}
