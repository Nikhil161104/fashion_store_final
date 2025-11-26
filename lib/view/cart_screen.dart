import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../utils/app_textstyles.dart';
import '../utils/app_themes.dart';
import '../utils/formatters.dart';
import '../services/firebase_service.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final FirebaseService _firebaseService = FirebaseService();

  double _calculateTotal(List<Map<String, dynamic>> items) {
    return items.fold(0.0, (sum, item) {
      final price = (item['price'] as num?)?.toDouble() ?? 0.0;
      final qty = (item['quantity'] as int?) ?? 1;
      return sum + (price * qty);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.backgroundColor,
      appBar: AppBar(
        title: const Text('My Cart'),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _firebaseService.getUserCart(),
        builder: (context, snapshot) {
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Column(
              children: [
                Expanded(
                  child: Center(
                    child: Text(
                      'Your cart is empty',
                      style: AppTextstyles.bodyLarge.copyWith(
                        color: AppThemes.lightGray,
                      ),
                    ),
                  ),
                ),
                _bottomBar(items: []),
              ],
            );
          }

          final items = snapshot.data!.docs.map((doc) {
            final data = doc.data() as Map<String, dynamic>;
            return {
              'id': doc.id,
              'productId': data['productId'] ?? doc.id,
              'productName': data['productName'] ?? '',
              'price': (data['price'] as num?)?.toDouble() ?? 0.0,
              'quantity': data['quantity'] ?? 1,
              'imageUrl': data['imageUrl'] ?? '',
            };
          }).toList();

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    return _cartItem(items[index]);
                  },
                ),
              ),
              _bottomBar(items: items),
            ],
          );
        },
      ),
    );
  }

  Widget _cartItem(Map<String, dynamic> item) {
    final productId = item['productId'] as String;
    final quantity = item['quantity'] as int;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 80,
              height: 80,
              color: AppThemes.backgroundColor,
              child: Image.network(
                item['imageUrl'] ?? '',
                fit: BoxFit.contain,
                alignment: Alignment.center,
                errorBuilder: (c, e, s) => Container(
                  color: AppThemes.darkGray,
                  child: const Icon(Icons.image, color: Colors.white),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['productName'] ?? '',
                  style: AppTextstyles.bodyMedium.copyWith(
                    color: AppThemes.darkGray,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  CurrencyFormatter.formatInr(item['price'] ?? 0.0),
                  style: AppTextstyles.bodySmall.copyWith(
                    color: AppThemes.primaryOrange,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              _qtyBtn(Icons.remove, () async {
                await _firebaseService.updateCartQuantity(
                  productId,
                  quantity - 1,
                );
              }),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text('$quantity', style: AppTextstyles.bodyMedium),
              ),
              _qtyBtn(Icons.add, () async {
                await _firebaseService.updateCartQuantity(
                  productId,
                  quantity + 1,
                );
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _qtyBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: AppThemes.backgroundColor,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 18, color: AppThemes.darkGray),
      ),
    );
  }

  Widget _bottomBar({required List<Map<String, dynamic>> items}) {
    final total = _calculateTotal(items);
    
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, -4),
          )
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total', style: AppTextstyles.h3.copyWith(color: AppThemes.darkGray)),
              Text(
                CurrencyFormatter.formatInr(total),
                style: AppTextstyles.h2.copyWith(color: AppThemes.primaryOrange, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: items.isEmpty
                  ? null
                  : () => Get.to(() => CheckoutScreen(cartItems: items)),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppThemes.primaryOrange,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text('Check Out', style: AppTextstyles.buttonLarge.copyWith(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
