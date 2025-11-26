import 'package:flutter/material.dart';
import '../utils/app_textstyles.dart';
import '../utils/app_themes.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.backgroundColor,
      appBar: AppBar(
        title: const Text('Help & Support'),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _faq('How to track my order?', 'Go to My Orders > View Details to see the live status.'),
          const SizedBox(height: 12),
          _faq('How to return a product?', 'Open the order details and tap on Request Return.'),
          const SizedBox(height: 12),
          _faq('Payment failed but money deducted', 'It usually gets refunded in 3-5 business days.'),
          const SizedBox(height: 16),
          _contactCard(),
        ],
      ),
    );
  }

  Widget _faq(String q, String a) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2))]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(q, style: AppTextstyles.bodyMedium.copyWith(color: AppThemes.darkGray, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text(a, style: AppTextstyles.bodySmall.copyWith(color: AppThemes.lightGray, height: 1.4)),
        ],
      ),
    );
  }

  Widget _contactCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2))]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Need more help?', style: AppTextstyles.h3.copyWith(color: AppThemes.darkGray, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('Email: support@fashionstore.app', style: AppTextstyles.bodySmall.copyWith(color: AppThemes.lightGray)),
          const SizedBox(height: 6),
          Text('Phone: +91 98765 43210', style: AppTextstyles.bodySmall.copyWith(color: AppThemes.lightGray)),
        ],
      ),
    );
  }
}
