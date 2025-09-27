import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:laza_ecommerce/DB/firebase/order_model.dart' as order_model;

class OrdersRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Create a new order
  Future<void> createOrder(order_model.Order order) async {
    try {
      await _firestore
          .collection('orders')
          .doc(order.orderId)
          .set(order.toMap());
      print('Order created successfully: ${order.orderId}');
    } catch (e) {
      print('Error creating order: $e');
      throw Exception('Failed to create order: $e');
    }
  }

  // Get orders for current user
  Future<List<order_model.Order>> getUserOrders() async {
    try {
      final currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('No user logged in');
      }

      final querySnapshot = await _firestore
          .collection('orders')
          .where('userId', isEqualTo: currentUser.uid)
          .orderBy('orderDate', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => order_model.Order.fromMap(doc.data()))
          .toList();
    } catch (e) {
      print('Error getting user orders: $e');
      throw Exception('Failed to get orders: $e');
    }
  }

  // Get orders by user email (fallback method)
  Future<List<order_model.Order>> getUserOrdersByEmail(String userEmail) async {
    try {
      final querySnapshot = await _firestore
          .collection('orders')
          .where('userEmail', isEqualTo: userEmail)
          .orderBy('orderDate', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => order_model.Order.fromMap(doc.data()))
          .toList();
    } catch (e) {
      print('Error getting user orders by email: $e');
      throw Exception('Failed to get orders: $e');
    }
  }

  // Get completed orders for current user
  Future<List<order_model.Order>> getCompletedOrders() async {
    try {
      final currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('No user logged in');
      }

      final querySnapshot = await _firestore
          .collection('orders')
          .where('userId', isEqualTo: currentUser.uid)
          .where('status', isEqualTo: 'completed')
          .orderBy('orderDate', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => order_model.Order.fromMap(doc.data()))
          .toList();
    } catch (e) {
      print('Error getting completed orders: $e');
      throw Exception('Failed to get completed orders: $e');
    }
  }

  // Update order status
  Future<void> updateOrderStatus(String orderId, String status) async {
    try {
      await _firestore
          .collection('orders')
          .doc(orderId)
          .update({'status': status});
      print('Order status updated: $orderId -> $status');
    } catch (e) {
      print('Error updating order status: $e');
      throw Exception('Failed to update order status: $e');
    }
  }

  // Get order by ID
  Future<order_model.Order?> getOrderById(String orderId) async {
    try {
      final doc = await _firestore
          .collection('orders')
          .doc(orderId)
          .get();

      if (doc.exists) {
        return order_model.Order.fromMap(doc.data()!);
      }
      return null;
    } catch (e) {
      print('Error getting order by ID: $e');
      throw Exception('Failed to get order: $e');
    }
  }
}