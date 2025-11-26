import 'package:flutter/material.dart';
import '../utils/app_textstyles.dart';
import '../utils/app_themes.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkMode = false;
  bool _pushNotifications = true;
  bool _emailOffers = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.backgroundColor,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _section('General', [
            _switchTile(
              'Dark Mode',
              _darkMode,
              (v) => setState(() => _darkMode = v),
            ),
          ]),
          const SizedBox(height: 12),
          _section('Notifications', [
            _switchTile(
              'Push Notifications',
              _pushNotifications,
              (v) => setState(() => _pushNotifications = v),
            ),
            _switchTile(
              'Email Offers',
              _emailOffers,
              (v) => setState(() => _emailOffers = v),
            ),
          ]),
          const SizedBox(height: 12),
          _section('Account', [
            _arrowTile('Change Password'),
            _arrowTile('Privacy & Security'),
          ]),
        ],
      ),
    );
  }

  Widget _section(String title, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextstyles.h3.copyWith(
              color: AppThemes.darkGray,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }

  Widget _switchTile(String title, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        title,
        style: AppTextstyles.bodyMedium.copyWith(
          color: AppThemes.darkGray,
          fontWeight: FontWeight.w600,
        ),
      ),
      value: value,
      onChanged: onChanged,
      activeColor: AppThemes.primaryOrange,
    );
  }

  Widget _arrowTile(String title) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        title,
        style: AppTextstyles.bodyMedium.copyWith(
          color: AppThemes.darkGray,
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: const Icon(Icons.chevron_right, color: AppThemes.lightGray),
      onTap: () {},
    );
  }
}
