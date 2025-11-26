import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/app_textstyles.dart';
import '../utils/app_themes.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(
            Icons.arrow_back_ios,
            color: AppThemes.darkGray,
          ),
        ),
        title: Text(
          'Notifications',
          style: AppTextstyles.h3.copyWith(
            color: AppThemes.darkGray,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {
              Get.snackbar(
                'Success',
                'All notifications marked as read!',
                backgroundColor: AppThemes.primaryOrange,
                colorText: Colors.white,
              );
            },
            child: Text(
              'Mark all as read',
              style: AppTextstyles.bodySmall.copyWith(
                color: AppThemes.primaryOrange,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 4,
        itemBuilder: (context, index) {
          final notifications = [
            {
              'title': 'Order Confirmed',
              'message': 'Your order #12345 has been confirmed and is being processed.',
              'time': '10 min ago',
              'icon': Icons.check_circle,
              'color': AppThemes.primaryOrange,
            },
            {
              'title': 'Special Offer',
              'message': 'Get 30% off on all shoes. Limited time offer!',
              'time': '1 hour ago',
              'icon': Icons.local_offer,
              'color': Colors.amber,
            },
            {
              'title': 'Out for Delivery',
              'message': 'Your package is out for delivery and will arrive soon.',
              'time': 'Yesterday',
              'icon': Icons.local_shipping,
              'color': Colors.green,
            },
            {
              'title': 'Payment Successful',
              'message': 'Your payment of \$88.00 has been processed successfully.',
              'time': '2 days ago',
              'icon': Icons.payment,
              'color': Colors.red,
            },
          ];
          
          return _buildNotificationCard(
            title: notifications[index]['title'] as String,
            message: notifications[index]['message'] as String,
            time: notifications[index]['time'] as String,
            icon: notifications[index]['icon'] as IconData,
            color: notifications[index]['color'] as Color,
          );
        },
      ),
    );
  }

  Widget _buildNotificationCard({
    required String title,
    required String message,
    required String time,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Icon(
              icon,
              color: color,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextstyles.bodyMedium.copyWith(
                    color: AppThemes.darkGray,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: AppTextstyles.bodySmall.copyWith(
                    color: AppThemes.lightGray,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  time,
                  style: AppTextstyles.bodySmall.copyWith(
                    color: AppThemes.lightGray.withOpacity(0.7),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
