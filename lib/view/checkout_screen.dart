import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/app_textstyles.dart';
import '../utils/app_themes.dart';
import '../utils/formatters.dart';
import '../services/firebase_service.dart';

class CheckoutScreen extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;
  
  const CheckoutScreen({super.key, required this.cartItems});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final FirebaseService _firebaseService = FirebaseService();
  bool _isPlacingOrder = false;

  double get subtotal => widget.cartItems.fold(0.0, (sum, item) {
    final price = (item['price'] as num?)?.toDouble() ?? 0.0;
    final qty = (item['quantity'] as int?) ?? 1;
    return sum + (price * qty);
  });

  double get shipping => 80.0;
  double get tax => subtotal * 0.18; // 18% GST
  double get total => subtotal + shipping + tax;

  Future<void> _placeOrder() async {
    setState(() => _isPlacingOrder = true);

    try {
      final orderItems = widget.cartItems.map((item) => {
        'productId': item['productId'] ?? '',
        'productName': item['productName'] ?? '',
        'price': item['price'] ?? 0.0,
        'quantity': item['quantity'] ?? 1,
        'imageUrl': item['imageUrl'] ?? '',
      }).toList();

      final orderId = await _firebaseService.createOrder(
        items: orderItems,
        subtotal: subtotal,
        shipping: shipping,
        tax: tax,
        total: total,
        shippingAddress: {
          'name': 'John Wick',
          'address': '93 Splitsville Lane, Los Angeles, CA',
          'phone': '+1 555 010 555',
        },
        paymentMethod: 'Credit Card',
      );

      // Clear cart after successful order
      await _firebaseService.clearCart();

      setState(() => _isPlacingOrder = false);

      Get.snackbar(
        'Order Placed',
        'Your order #$orderId has been placed successfully!',
        backgroundColor: AppThemes.primaryOrange,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );

      // Navigate back
      Get.back();
      Get.back(); // Go back to cart screen
    } catch (e) {
      setState(() => _isPlacingOrder = false);
      Get.snackbar(
        'Error',
        'Failed to place order: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.backgroundColor,
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _section(
            title: 'Shipping Address',
            trailing: Icons.edit,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('John Wick', style: AppTextstyles.bodyMedium.copyWith(color: AppThemes.darkGray, fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                Text('93 Splitsville Lane, Los Angeles, CA', style: AppTextstyles.bodySmall.copyWith(color: AppThemes.lightGray)),
                const SizedBox(height: 6),
                Text('+1 555 010 555', style: AppTextstyles.bodySmall.copyWith(color: AppThemes.lightGray)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _section(
            title: 'Payment Method',
            trailing: Icons.credit_card,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppThemes.backgroundColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.credit_card, color: AppThemes.darkGray),
                      const SizedBox(width: 8),
                      Text('•••• 2456', style: AppTextstyles.bodyMedium.copyWith(color: AppThemes.darkGray)),
                    ],
                  ),
                ),
                const Spacer(),
                const Icon(Icons.check_circle, color: AppThemes.primaryOrange),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _section(
            title: 'Order Summary',
            child: Column(
              children: [
                _row('Subtotal', CurrencyFormatter.formatInr(subtotal)),
                _row('Shipping', CurrencyFormatter.formatInr(shipping)),
                _row('Tax', CurrencyFormatter.formatInr(tax)),
                const Divider(height: 24),
                _row('Total', CurrencyFormatter.formatInr(total), bold: true, color: AppThemes.primaryOrange),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: _isPlacingOrder ? null : _placeOrder,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppThemes.primaryOrange,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: _isPlacingOrder
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : Text(
                      'Place Order  ${CurrencyFormatter.formatInr(total)}',
                      style: AppTextstyles.buttonLarge.copyWith(color: Colors.white),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _section({required String title, IconData? trailing, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2))]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(title, style: AppTextstyles.h3.copyWith(color: AppThemes.darkGray, fontWeight: FontWeight.w600)),
              const Spacer(),
              if (trailing != null) Icon(trailing, color: AppThemes.lightGray),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _row(String left, String right, {bool bold = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(left, style: AppTextstyles.bodyMedium.copyWith(color: AppThemes.darkGray, fontWeight: bold ? FontWeight.w700 : FontWeight.w400)),
          Text(right, style: AppTextstyles.bodyMedium.copyWith(color: color ?? AppThemes.darkGray, fontWeight: bold ? FontWeight.w700 : FontWeight.w400)),
        ],
      ),
    );
  }
}
