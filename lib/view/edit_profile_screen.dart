import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/app_textstyles.dart';
import '../utils/app_themes.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _nameController = TextEditingController(text: 'Alex Johnson');
  final _emailController = TextEditingController(text: 'alex@gmail.com');
  final _phoneController = TextEditingController(text: '+1 202 555 0123');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.backgroundColor,
      appBar: AppBar(
        title: const Text('Edit Profile'),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: GestureDetector(
              onTap: _showChangePhotoSheet,
              child: Stack(
                children: [
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(color: AppThemes.primaryOrange, borderRadius: BorderRadius.circular(45)),
                    child: const Icon(Icons.person, color: Colors.white, size: 40),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 6)]),
                      child: const Icon(Icons.edit, size: 16, color: AppThemes.primaryOrange),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          _field('Full Name', _nameController),
          const SizedBox(height: 12),
          _field('Email', _emailController),
          const SizedBox(height: 12),
          _field('Phone', _phoneController, keyboardType: TextInputType.phone),
          const SizedBox(height: 24),
          SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                Get.snackbar('Saved', 'Profile updated successfully!', backgroundColor: AppThemes.primaryOrange, colorText: Colors.white);
                Get.back();
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppThemes.primaryOrange, foregroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              child: Text('Save Changes', style: AppTextstyles.buttonLarge.copyWith(color: Colors.white)),
            ),
          )
        ],
      ),
    );
  }

  Widget _field(String label, TextEditingController controller, {TextInputType keyboardType = TextInputType.text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextstyles.bodySmall.copyWith(color: AppThemes.lightGray)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppThemes.lightGray.withOpacity(0.3))),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppThemes.lightGray.withOpacity(0.3))),
            focusedBorder: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12)), borderSide: BorderSide(color: AppThemes.primaryOrange, width: 2)),
          ),
        ),
      ],
    );
  }

  void _showChangePhotoSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 48,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(color: AppThemes.lightGray.withOpacity(0.4), borderRadius: BorderRadius.circular(2)),
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera, color: AppThemes.primaryOrange),
                title: const Text('Take Photo'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library, color: AppThemes.primaryOrange),
                title: const Text('Choose from Gallery'),
                onTap: () => Navigator.pop(context),
              ),
              const SizedBox(height: 6),
            ],
          ),
        );
      },
    );
  }
}
