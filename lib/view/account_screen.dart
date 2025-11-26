import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/app_textstyles.dart';
import '../utils/app_themes.dart';
import 'settings_screen.dart';
import 'edit_profile_screen.dart';
import 'wishlist_screen.dart';
import 'orders_screen.dart';
import 'addresses_screen.dart';
import 'help_support_screen.dart';
import 'auth/login_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.backgroundColor,
      appBar: AppBar(
        title: const Text('My Account'),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _profileHeader(),
          const SizedBox(height: 16),
          _menuItem(Icons.settings, 'Settings', () => Get.to(() => const SettingsScreen())),
          _menuItem(Icons.person, 'Edit Profile', () => Get.to(() => const EditProfileScreen())),
          _menuItem(Icons.receipt_long, 'My Orders', () => Get.to(() => const OrdersScreen())),
          _menuItem(Icons.location_on_outlined, 'Shipping Addresses', () => Get.to(() => const AddressesScreen())),
          _menuItem(Icons.favorite_border, 'My Wishlist', () => Get.to(() => const WishlistScreen())),
          _menuItem(Icons.help_outline, 'Help & Support', () => Get.to(() => const HelpSupportScreen())),
          _menuItem(Icons.logout, 'Logout', () {
            Get.offAll(() => const LoginScreen());
          }),
        ],
      ),
    );
  }

  Widget _profileHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppThemes.primaryOrange,
              borderRadius: BorderRadius.circular(32),
            ),
            child: const Icon(Icons.person, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Alex Johnson', style: AppTextstyles.h3.copyWith(color: AppThemes.darkGray, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text('alex.johnson@gmail.com', style: AppTextstyles.bodySmall.copyWith(color: AppThemes.lightGray)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuItem(IconData icon, String title, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: ListTile(
        leading: Icon(icon, color: AppThemes.primaryOrange),
        title: Text(title, style: AppTextstyles.bodyMedium.copyWith(color: AppThemes.darkGray, fontWeight: FontWeight.w600)),
        trailing: const Icon(Icons.chevron_right, color: AppThemes.lightGray),
        onTap: onTap,
      ),
    );
  }
}
