import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/app_textstyles.dart';
import '../utils/app_themes.dart';

class AddressesScreen extends StatefulWidget {
  const AddressesScreen({super.key});

  @override
  State<AddressesScreen> createState() => _AddressesScreenState();
}

class _AddressesScreenState extends State<AddressesScreen> {
  final List<Map<String, dynamic>> _items = [
    {
      'name': 'Home',
      'address': '93 Splitsville Lane, LA',
      'city': 'Los Angeles',
      'state': 'CA',
      'zip': '90001',
      'phone': '+1 555 010 555',
      'isDefault': true,
    },
    {
      'name': 'Office',
      'address': '401 Mason St',
      'city': 'San Francisco',
      'state': 'CA',
      'zip': '94102',
      'phone': '+1 555 014 111',
      'isDefault': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.backgroundColor,
      appBar: AppBar(
        title: const Text('Shipping Address'),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _items.length,
        itemBuilder: (context, index) {
          final a = _items[index];
          return _addressCard(a, index);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddressForm(),
        backgroundColor: AppThemes.primaryOrange,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _addressCard(Map<String, dynamic> a, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
          Row(
            children: [
              Text(
                a['name'],
                style: AppTextstyles.bodyMedium.copyWith(
                  color: AppThemes.darkGray,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 8),
              if (a['isDefault']) _defaultBadge(),
              const Spacer(),
              IconButton(
                onPressed: () => _showAddressForm(editIndex: index),
                icon: const Icon(Icons.edit, color: AppThemes.lightGray),
              ),
              IconButton(
                onPressed: () => _confirmDelete(index),
                icon: const Icon(
                  Icons.delete_outline,
                  color: AppThemes.lightGray,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '${a['address']}, ${a['city']}',
            style: AppTextstyles.bodySmall.copyWith(color: AppThemes.lightGray),
          ),
          const SizedBox(height: 6),
          Text(
            '${a['state']} ${a['zip']}',
            style: AppTextstyles.bodySmall.copyWith(color: AppThemes.lightGray),
          ),
          const SizedBox(height: 6),
          Text(
            a['phone'],
            style: AppTextstyles.bodySmall.copyWith(color: AppThemes.lightGray),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Radio<bool>(
                value: true,
                groupValue: a['isDefault'],
                activeColor: AppThemes.primaryOrange,
                onChanged: (_) => _setDefault(index),
              ),
              Text(
                'Set as default',
                style: AppTextstyles.bodySmall.copyWith(
                  color: AppThemes.darkGray,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _defaultBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppThemes.primaryOrange.withOpacity(0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        'Default',
        style: AppTextstyles.bodySmall.copyWith(
          color: AppThemes.primaryOrange,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  void _setDefault(int index) {
    setState(() {
      for (int i = 0; i < _items.length; i++) {
        _items[i]['isDefault'] = i == index;
      }
    });
  }

  Future<void> _confirmDelete(int index) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppThemes.primaryOrange.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: const Icon(
                    Icons.delete_outline,
                    color: AppThemes.primaryOrange,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Delete Address',
                  style: AppTextstyles.h3.copyWith(
                    color: AppThemes.darkGray,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Are you sure you want to delete this address?',
                  style: AppTextstyles.bodySmall.copyWith(
                    color: AppThemes.lightGray,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context, false),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            color: AppThemes.lightGray.withOpacity(0.4),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          'Cancel',
                          style: AppTextstyles.buttonMedium.copyWith(
                            color: AppThemes.darkGray,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context, true),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppThemes.primaryOrange,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          'Delete',
                          style: AppTextstyles.buttonMedium.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );

    if (result == true) {
      setState(() => _items.removeAt(index));
      Get.snackbar(
        'Deleted',
        'Address removed',
        backgroundColor: AppThemes.primaryOrange,
        colorText: Colors.white,
      );
    }
  }

  Future<void> _showAddressForm({int? editIndex}) async {
    final isEdit = editIndex != null;
    final data = isEdit
        ? Map<String, dynamic>.from(_items[editIndex])
        : {
            'name': '',
            'address': '',
            'city': '',
            'state': '',
            'zip': '',
            'phone': '',
            'isDefault': false,
          };

    final nameCtrl = TextEditingController(text: data['name']);
    final addrCtrl = TextEditingController(text: data['address']);
    final cityCtrl = TextEditingController(text: data['city']);
    final stateCtrl = TextEditingController(text: data['state']);
    final zipCtrl = TextEditingController(text: data['zip']);
    final phoneCtrl = TextEditingController(text: data['phone']);

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 48,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppThemes.lightGray.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  isEdit ? 'Edit Address' : 'Add Address',
                  style: AppTextstyles.h3.copyWith(
                    color: AppThemes.darkGray,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                _field('Label', nameCtrl),
                const SizedBox(height: 10),
                _field('Address', addrCtrl),
                const SizedBox(height: 10),
                _field('City', cityCtrl),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(child: _field('State', stateCtrl)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _field(
                        'ZIP',
                        zipCtrl,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _field('Phone', phoneCtrl, keyboardType: TextInputType.phone),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      final newItem = {
                        'name': nameCtrl.text.trim(),
                        'address': addrCtrl.text.trim(),
                        'city': cityCtrl.text.trim(),
                        'state': stateCtrl.text.trim(),
                        'zip': zipCtrl.text.trim(),
                        'phone': phoneCtrl.text.trim(),
                        'isDefault': isEdit ? data['isDefault'] : false,
                      };
                      if (isEdit) {
                        setState(() => _items[editIndex!] = newItem);
                      } else {
                        setState(() => _items.add(newItem));
                      }
                      Navigator.pop(context);
                      Get.snackbar(
                        'Saved',
                        'Address saved',
                        backgroundColor: AppThemes.primaryOrange,
                        colorText: Colors.white,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppThemes.primaryOrange,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Save Changes',
                      style: AppTextstyles.buttonLarge.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _field(
    String label,
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextstyles.bodySmall.copyWith(color: AppThemes.lightGray),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppThemes.lightGray.withOpacity(0.3),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppThemes.lightGray.withOpacity(0.3),
              ),
            ),
            focusedBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              borderSide: BorderSide(color: AppThemes.primaryOrange, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
