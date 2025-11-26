import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get current user ID
  String? get currentUserId => _auth.currentUser?.uid;

  // ========== USER MANAGEMENT ==========
  
  /// Save or update user data
  Future<void> saveUserData({
    required String userId,
    required String email,
    String? fullName,
    String? phoneNumber,
    String? profileImageUrl,
  }) async {
    try {
      await _firestore.collection('users').doc(userId).set({
        'email': email,
        'fullName': fullName ?? '',
        'phoneNumber': phoneNumber ?? '',
        'profileImageUrl': profileImageUrl ?? '',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'lastLoginAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } catch (e) {
      throw Exception('Failed to save user data: $e');
    }
  }

  /// Update user last login time
  Future<void> updateLastLogin(String userId) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        'lastLoginAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      // Silent fail for login tracking
    }
  }

  /// Get user data
  Future<Map<String, dynamic>?> getUserData(String userId) async {
    try {
      final doc = await _firestore.collection('users').doc(userId).get();
      return doc.data();
    } catch (e) {
      return null;
    }
  }

  // ========== PRODUCT VIEWS ==========
  
  /// Track product view
  Future<void> trackProductView({
    required String productId,
    required String productName,
    required double price,
    String? category,
    String? imageUrl,
  }) async {
    if (currentUserId == null) return;

    try {
      await _firestore
          .collection('users')
          .doc(currentUserId)
          .collection('productViews')
          .doc(productId)
          .set({
        'productId': productId,
        'productName': productName,
        'price': price,
        'category': category ?? '',
        'imageUrl': imageUrl ?? '',
        'viewedAt': FieldValue.serverTimestamp(),
        'viewCount': FieldValue.increment(1),
      }, SetOptions(merge: true));
    } catch (e) {
      // Silent fail for view tracking
    }
  }

  /// Get user's viewed products
  Stream<QuerySnapshot> getUserProductViews() {
    if (currentUserId == null) {
      return const Stream.empty();
    }
    return _firestore
        .collection('users')
        .doc(currentUserId)
        .collection('productViews')
        .orderBy('viewedAt', descending: true)
        .limit(50)
        .snapshots();
  }

  // ========== LIKES/WISHLIST ==========
  
  /// Add product to wishlist
  Future<void> addToWishlist({
    required String productId,
    required String productName,
    required double price,
    String? category,
    String? imageUrl,
  }) async {
    if (currentUserId == null) return;

    try {
      await _firestore
          .collection('users')
          .doc(currentUserId)
          .collection('wishlist')
          .doc(productId)
          .set({
        'productId': productId,
        'productName': productName,
        'price': price,
        'category': category ?? '',
        'imageUrl': imageUrl ?? '',
        'addedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to add to wishlist: $e');
    }
  }

  /// Remove product from wishlist
  Future<void> removeFromWishlist(String productId) async {
    if (currentUserId == null) return;

    try {
      await _firestore
          .collection('users')
          .doc(currentUserId)
          .collection('wishlist')
          .doc(productId)
          .delete();
    } catch (e) {
      throw Exception('Failed to remove from wishlist: $e');
    }
  }

  /// Get user's wishlist
  Stream<QuerySnapshot> getUserWishlist() {
    if (currentUserId == null) {
      return const Stream.empty();
    }
    return _firestore
        .collection('users')
        .doc(currentUserId)
        .collection('wishlist')
        .orderBy('addedAt', descending: true)
        .snapshots();
  }

  /// Check if product is in wishlist
  Future<bool> isInWishlist(String productId) async {
    if (currentUserId == null) return false;

    try {
      final doc = await _firestore
          .collection('users')
          .doc(currentUserId)
          .collection('wishlist')
          .doc(productId)
          .get();
      return doc.exists;
    } catch (e) {
      return false;
    }
  }

  // ========== CART ==========
  
  /// Add product to cart
  Future<void> addToCart({
    required String productId,
    required String productName,
    required double price,
    required int quantity,
    String? imageUrl,
  }) async {
    if (currentUserId == null) return;

    try {
      await _firestore
          .collection('users')
          .doc(currentUserId)
          .collection('cart')
          .doc(productId)
          .set({
        'productId': productId,
        'productName': productName,
        'price': price,
        'quantity': quantity,
        'imageUrl': imageUrl ?? '',
        'addedAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } catch (e) {
      throw Exception('Failed to add to cart: $e');
    }
  }

  /// Update cart item quantity
  Future<void> updateCartQuantity(String productId, int quantity) async {
    if (currentUserId == null) return;

    try {
      if (quantity <= 0) {
        await removeFromCart(productId);
      } else {
        await _firestore
            .collection('users')
            .doc(currentUserId)
            .collection('cart')
            .doc(productId)
            .update({
          'quantity': quantity,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }
    } catch (e) {
      throw Exception('Failed to update cart: $e');
    }
  }

  /// Remove product from cart
  Future<void> removeFromCart(String productId) async {
    if (currentUserId == null) return;

    try {
      await _firestore
          .collection('users')
          .doc(currentUserId)
          .collection('cart')
          .doc(productId)
          .delete();
    } catch (e) {
      throw Exception('Failed to remove from cart: $e');
    }
  }

  /// Get user's cart items
  Stream<QuerySnapshot> getUserCart() {
    if (currentUserId == null) {
      return const Stream.empty();
    }
    return _firestore
        .collection('users')
        .doc(currentUserId)
        .collection('cart')
        .snapshots();
  }

  /// Clear user's cart
  Future<void> clearCart() async {
    if (currentUserId == null) return;

    try {
      final cartSnapshot = await _firestore
          .collection('users')
          .doc(currentUserId)
          .collection('cart')
          .get();

      final batch = _firestore.batch();
      for (var doc in cartSnapshot.docs) {
        batch.delete(doc.reference);
      }
      await batch.commit();
    } catch (e) {
      throw Exception('Failed to clear cart: $e');
    }
  }

  // ========== ORDERS ==========
  
  /// Create an order
  Future<String> createOrder({
    required List<Map<String, dynamic>> items,
    required double subtotal,
    required double shipping,
    required double tax,
    required double total,
    required Map<String, dynamic> shippingAddress,
    String? paymentMethod,
  }) async {
    if (currentUserId == null) {
      throw Exception('User not authenticated');
    }

    try {
      final orderRef = _firestore.collection('orders').doc();
      
      await orderRef.set({
        'userId': currentUserId,
        'orderId': orderRef.id,
        'items': items,
        'subtotal': subtotal,
        'shipping': shipping,
        'tax': tax,
        'total': total,
        'shippingAddress': shippingAddress,
        'paymentMethod': paymentMethod ?? 'Credit Card',
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // Also save to user's orders subcollection
      await _firestore
          .collection('users')
          .doc(currentUserId)
          .collection('orders')
          .doc(orderRef.id)
          .set({
        'orderId': orderRef.id,
        'items': items,
        'subtotal': subtotal,
        'shipping': shipping,
        'tax': tax,
        'total': total,
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
      });

      return orderRef.id;
    } catch (e) {
      throw Exception('Failed to create order: $e');
    }
  }

  /// Get user's orders
  Stream<QuerySnapshot> getUserOrders() {
    if (currentUserId == null) {
      return const Stream.empty();
    }
    return _firestore
        .collection('users')
        .doc(currentUserId)
        .collection('orders')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  /// Get all orders (for admin)
  Stream<QuerySnapshot> getAllOrders() {
    return _firestore
        .collection('orders')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // ========== ANALYTICS ==========
  
  /// Track user activity
  Future<void> trackActivity({
    required String activityType,
    Map<String, dynamic>? metadata,
  }) async {
    if (currentUserId == null) return;

    try {
      await _firestore
          .collection('users')
          .doc(currentUserId)
          .collection('activities')
          .add({
        'activityType': activityType,
        'metadata': metadata ?? {},
        'timestamp': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      // Silent fail for activity tracking
    }
  }
}

