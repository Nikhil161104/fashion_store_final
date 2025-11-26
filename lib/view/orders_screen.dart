import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/app_textstyles.dart';
import '../utils/app_themes.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabController = TabController(length: 3, vsync: this);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text('My Orders'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Container(
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _tabBar(),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _ordersList(_activeOrders),
          _ordersList(_completedOrders),
          _ordersList(_cancelledOrders),
        ],
      ),
    );
  }

  Widget _tabBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppThemes.backgroundColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: TabBar(
        controller: _tabController,
        labelColor: Colors.white,
        unselectedLabelColor: AppThemes.darkGray,
        indicator: BoxDecoration(
          color: AppThemes.primaryOrange,
          borderRadius: BorderRadius.circular(8),
        ),
        labelStyle: AppTextstyles.bodySmall.copyWith(fontWeight: FontWeight.w600),
        tabs: const [
          Tab(text: 'Active'),
          Tab(text: 'Completed'),
          Tab(text: 'Cancelled'),
        ],
      ),
    );
  }

  Widget _ordersList(List<Map<String, dynamic>> items) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final o = items[index];
        return _orderCard(
          image: o['image'] as String,
          id: o['id'] as String,
          date: o['date'] as String,
          status: o['status'] as String,
          statusColor: o['color'] as Color,
        );
      },
    );
  }

  Widget _orderCard({
    required String image,
    required String id,
    required String date,
    required String status,
    required Color statusColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Column(
        children: [
          ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                image,
                width: 48,
                height: 48,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(width: 48, height: 48, color: AppThemes.darkGray, child: const Icon(Icons.image, color: Colors.white, size: 20)),
              ),
            ),
            title: Text(id, style: AppTextstyles.bodyMedium.copyWith(color: AppThemes.darkGray, fontWeight: FontWeight.w600)),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                children: [
                  _statusBadge(status, statusColor),
                  const SizedBox(width: 8),
                  Text(date, style: AppTextstyles.bodySmall.copyWith(color: AppThemes.lightGray)),
                ],
              ),
            ),
            trailing: TextButton(
              onPressed: () {
                Get.snackbar('Order', 'Viewing order $id', backgroundColor: AppThemes.primaryOrange, colorText: Colors.white);
              },
              child: Text('View Details', style: AppTextstyles.bodySmall.copyWith(color: AppThemes.primaryOrange, fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
      child: Text(text, style: AppTextstyles.bodySmall.copyWith(color: color, fontWeight: FontWeight.w600)),
    );
  }

  // Mock data
  final List<Map<String, dynamic>> _activeOrders = [
    {'image': 'assets/images/shoes1.jpg', 'id': 'ORDER #75820', 'date': 'Today, 9:30 AM', 'status': 'On Going', 'color': Colors.green},
    {'image': 'assets/images/shoes2.jpg', 'id': 'ORDER #75819', 'date': 'Yesterday, 4:10 PM', 'status': 'On Going', 'color': Colors.green},
  ];

  final List<Map<String, dynamic>> _completedOrders = [
    {'image': 'assets/images/shoes3.jpg', 'id': 'ORDER #75800', 'date': 'Aug 03, 2025', 'status': 'Delivered', 'color': Colors.blue},
    {'image': 'assets/images/shoes1.jpg', 'id': 'ORDER #75788', 'date': 'Jul 29, 2025', 'status': 'Delivered', 'color': Colors.blue},
    {'image': 'assets/images/shoes2.jpg', 'id': 'ORDER #75712', 'date': 'Jul 12, 2025', 'status': 'Delivered', 'color': Colors.blue},
  ];

  final List<Map<String, dynamic>> _cancelledOrders = [
    {'image': 'assets/images/shoes2.jpg', 'id': 'ORDER #75650', 'date': 'Jun 10, 2025', 'status': 'Cancelled', 'color': Colors.red},
  ];
}
