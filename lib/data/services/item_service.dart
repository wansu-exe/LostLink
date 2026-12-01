
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/item_model.dart';

class ItemService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _items =>
      _db.collection('items');

  /// Live stream of all items, newest first.
  Stream<List<ItemModel>> watchAllItems() {
    return _items
        .orderBy('created_at', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ItemModel.fromMap(doc.data()))
            .toList());
  }

  /// Live stream filtered by "lost" or "found".
  Stream<List<ItemModel>> watchItemsByStatus(String status) {
    if (status != 'lost' && status != 'found') {
      throw ArgumentError.value(
        status,
        'status',
        'Status must be either "lost" or "found".',
      );
    }

    return watchItemsByFound(status == 'found');
  }

  /// Live stream filtered by the found field.
  Stream<List<ItemModel>> watchItemsByFound(bool found) {
    return _items
        .where('found', isEqualTo: found)
        .orderBy('created_at', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ItemModel.fromMap(doc.data()))
            .toList());
  }

  Stream<List<ItemModel>> watchMyItems(String uid) {
    return _items
        .where('user_id', isEqualTo: uid)
        .orderBy('created_at', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ItemModel.fromMap(doc.data()))
            .toList());
  }

  Future<String> _generateNextItemId() async {
    final snapshot =
        await _items.orderBy('item_id', descending: true).limit(1).get();

    if (snapshot.docs.isEmpty) return 'ITM-001';

    final lastId = snapshot.docs.first.data()['item_id'] as String;
    final lastNumber = int.tryParse(lastId.split('-').last) ?? 0;

    return 'ITM-${(lastNumber + 1).toString().padLeft(3, '0')}';
  }

  /// Creates a new lost/found report.
  Future<String> addItem({
    required String name,
    required String description,
    required String location,
    required String status,
    required String category,
    required String reportedByUid,
    required String reportedByName,
    DateTime? date,
  }) async {
    if (status != 'lost' && status != 'found') {
      throw ArgumentError.value(status, 'status');
    }

    final itemId = await _generateNextItemId();
    final now = DateTime.now();

    await _items.doc(itemId).set({
      'item_id': itemId,
      'item_name': name,
      'description': description,
      'found': status == 'found',
      'status': status,
      'location_id': '',
      'location_name': location,
      'user_id': reportedByUid,
      'reported_by': reportedByName,
      'category': category,
      'image_path': null,
      'created_at': Timestamp.fromDate(date ?? now),
      'updated_at': FieldValue.serverTimestamp(),
    });

    return itemId;
  }

  /// Saves the uploaded photo URL to the item document.
  Future<void> updatePhotoUrl(String itemId, String photoUrl) async {
    await _items.doc(itemId).update({
      'image_path': photoUrl,
      'updated_at': FieldValue.serverTimestamp(),
    });
  }

  /// Retained for code that still uses the original image-path method.
  Future<void> updateImagePath(String itemId, String imagePath) {
    return updatePhotoUrl(itemId, imagePath);
  }
}
