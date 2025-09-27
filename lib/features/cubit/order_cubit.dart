import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:laza_ecommerce/DB/firebase/order_model.dart' as order_model;
import 'package:laza_ecommerce/DB/firebase/orders_repository.dart';
import 'package:laza_ecommerce/features/cubit/apistates.dart';

// Order States
abstract class OrderState {}

class OrderInitial extends OrderState {}

class OrderLoading extends OrderState {}

class OrderLoaded extends OrderState {
  final List<order_model.Order> orders;
  OrderLoaded(this.orders);
}

class OrderError extends OrderState {
  final String message;
  OrderError(this.message);
}

class OrderCubit extends Cubit<OrderState> {
  final OrdersRepository _ordersRepository = OrdersRepository();

  OrderCubit() : super(OrderInitial());

  // Load orders for current user
  Future<void> loadOrders([String? userEmail]) async {
    emit(OrderLoading());
    try {
      List<order_model.Order> orders;
      if (userEmail != null) {
        // Fallback method using email
        orders = await _ordersRepository.getUserOrdersByEmail(userEmail);
      } else {
        // Primary method using current user ID
        orders = await _ordersRepository.getUserOrders();
      }
      emit(OrderLoaded(orders));
    } catch (e) {
      emit(OrderError('Failed to load orders: $e'));
    }
  }

  // Load completed orders only
  Future<void> loadCompletedOrders() async {
    emit(OrderLoading());
    try {
      final orders = await _ordersRepository.getCompletedOrders();
      emit(OrderLoaded(orders));
    } catch (e) {
      print('Firebase error, using local orders: $e');
      // Fallback: use local orders
      final completedOrders = _localOrders.where((order) => order.status == 'completed').toList();
      emit(OrderLoaded(completedOrders));
    }
  }

  // Create and save order
  Future<void> createOrder(order_model.Order order) async {
    try {
      await _ordersRepository.createOrder(order);
      // Reload orders after creating
      await loadOrders();
    } catch (e) {
      print('Firebase error, using local storage: $e');
      // Fallback: store locally if Firebase fails
      _localOrders.add(order);
      emit(OrderLoaded(List.from(_localOrders)));
    }
  }

  // Local storage fallback
  final List<order_model.Order> _localOrders = [];

  // Generate a simple order ID
  String _generateOrderId() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    return 'ORD_$timestamp';
  }

  // Create order from cart items
  Future<order_model.Order> createOrderFromCart(List<CartItem> cartItems, String userEmail) async {
    final currentUser = FirebaseAuth.instance.currentUser;
    final userId = currentUser?.uid ?? '';

    final orderItems = cartItems.map((item) => order_model.OrderItem(
      productId: item.product.id ?? 0,
      productTitle: item.product.title ?? 'Unknown Product',
      productImage: item.product.image ?? '',
      price: item.product.price ?? 0.0,
      quantity: item.quantity,
    )).toList();

    final total = cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);

    final order = order_model.Order(
      orderId: _generateOrderId(),
      userId: userId,
      userEmail: userEmail,
      items: orderItems,
      total: total,
      orderDate: DateTime.now(),
      status: 'completed',
    );

    // Save to Firebase
    await createOrder(order);
    
    return order;
  }

  // Update order status
  Future<void> updateOrderStatus(String orderId, String status) async {
    try {
      await _ordersRepository.updateOrderStatus(orderId, status);
      // Reload orders after updating
      await loadOrders();
    } catch (e) {
      emit(OrderError('Failed to update order status: $e'));
    }
  }
}
