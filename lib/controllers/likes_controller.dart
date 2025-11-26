import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../services/firebase_service.dart';

class LikesController extends GetxController {
  final GetStorage _box = GetStorage();
  final FirebaseService _firebaseService = FirebaseService();
  static const String _key = 'likedProductIds';

  final RxSet<String> likedIds = <String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _loadLikes();
    _syncWithFirestore();
  }

  // Load likes from local storage
  void _loadLikes() {
    final List<dynamic>? stored = _box.read<List<dynamic>>(_key);
    if (stored != null) {
      likedIds.addAll(stored.map((e) => e.toString()));
    }
    ever<Set<String>>(likedIds, (_) => _box.write(_key, likedIds.toList()));
  }

  // Sync with Firestore
  void _syncWithFirestore() {
    _firebaseService.getUserWishlist().listen((snapshot) {
      final firestoreLikes = snapshot.docs
          .map((doc) => doc.id)
          .toSet();
      
      // Update local likes to match Firestore
      likedIds.clear();
      likedIds.addAll(firestoreLikes);
    });
  }

  bool isLiked(String productId) => likedIds.contains(productId);

  Future<void> toggleLike({
    required String productId,
    required String productName,
    required double price,
    String? category,
    String? imageUrl,
  }) async {
    if (likedIds.contains(productId)) {
      likedIds.remove(productId);
      // Remove from Firestore
      await _firebaseService.removeFromWishlist(productId);
    } else {
      likedIds.add(productId);
      // Add to Firestore
      await _firebaseService.addToWishlist(
        productId: productId,
        productName: productName,
        price: price,
        category: category,
        imageUrl: imageUrl,
      );
    }
  }
}
