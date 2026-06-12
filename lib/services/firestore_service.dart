import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../models/app_user.dart';
import '../models/message.dart';
import '../models/order.dart' as model_order;
import '../models/product.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // ==================================================
  // USERS
  // ==================================================

  Future<void> createUser(AppUser user) async {
    await _db.collection('users').doc(user.id).set(user.toJson());
  }

  Future<AppUser?> getUser(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();

    if (!doc.exists) return null;

    return AppUser.fromDocument(doc);
  }

  // ==================================================
  // PRODUCTS
  // ==================================================

  Future<String> addProduct(Product product) async {
    final docRef =
        await _db.collection('products').add(product.toJson());

    return docRef.id;
  }

  Future<void> updateProduct(Product product) async {
    await _db
        .collection('products')
        .doc(product.id)
        .update(product.toJson());
  }

  Stream<List<Product>> streamProducts() {
    return _db.collection('products').snapshots().map(
          (snap) => snap.docs
              .map((doc) => Product.fromDocument(doc))
              .toList(),
        );
  }

  Future<String> uploadProductImage(
    File imageFile, {
    String? productId,
  }) async {
    final fileName =
        productId ?? DateTime.now().millisecondsSinceEpoch.toString();

    final ref = _storage
        .ref()
        .child('product_images')
        .child('$fileName.jpg');

    final uploadTask = await ref.putFile(imageFile);

    return await uploadTask.ref.getDownloadURL();
  }

  // ==================================================
  // CATEGORIES
  // ==================================================

  Future<List<String>> fetchCategories() async {
    final snap = await _db.collection('products').get();

    return snap.docs
        .map((doc) => (doc.data()['category'] ?? '') as String)
        .where((c) => c.isNotEmpty)
        .toSet()
        .toList();
  }

  // ==================================================
  // ORDERS
  // ==================================================

  Future<String> createOrder(
    model_order.Order order,
  ) async {
    final docRef =
        await _db.collection('orders').add(order.toJson());

    return docRef.id;
  }

  Future<void> updateOrderStatus(
    String orderId,
    model_order.OrderStatus status,
  ) async {
    await _db.collection('orders').doc(orderId).update({
      'status': status.name,
    });
  }

  Future<model_order.Order?> getOrder(
    String orderId,
  ) async {
    final doc =
        await _db.collection('orders').doc(orderId).get();

    if (!doc.exists) return null;

    return model_order.Order.fromDocument(doc);
  }

  Stream<List<model_order.Order>> streamOrdersForBuyer(
    String buyerId,
  ) {
    return _db
        .collection('orders')
        .where('buyerId', isEqualTo: buyerId)
        .snapshots()
        .map(
          (snap) => snap.docs
              .map((doc) => model_order.Order.fromDocument(doc))
              .toList(),
        );
  }

  // ==================================================
  // FARMERS
  // ==================================================

  Stream<List<AppUser>> streamFarmers() {
    return _db
        .collection('farmers')
        .orderBy('lastActive', descending: true)
        .limit(10)
        .snapshots()
        .map(
          (snap) => snap.docs
              .map((doc) => AppUser.fromDocument(doc))
              .toList(),
        );
  }

  // ==================================================
  // MESSAGES
  // ==================================================

  Future<String> sendMessage(
    Message message,
  ) async {
    final docRef =
        await _db.collection('messages').add(message.toJson());

    return docRef.id;
  }

  Stream<List<Message>> streamChat(
    String userA,
    String userB,
  ) {
    return _db
        .collection('messages')
        .where(
          'senderId',
          whereIn: [userA, userB],
        )
        .where(
          'receiverId',
          whereIn: [userA, userB],
        )
        .orderBy('createdAt')
        .snapshots()
        .map(
          (snap) => snap.docs
              .map((doc) => Message.fromDocument(doc))
              .toList(),
        );
  }

  // ==================================================
  // TEST CONNECTION
  // ==================================================

  Future<void> testConnection() async {
    await _db.collection('test').add({
      'message': 'Firestore connected',
      'timestamp': Timestamp.now(),
    });
  }
}