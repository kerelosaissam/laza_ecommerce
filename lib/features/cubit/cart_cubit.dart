import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_ecommerce/features/cubit/apistates.dart';
import 'package:laza_ecommerce/DB/firebase/api/models/detail.dart';

class CartCubit extends Cubit<CartState> {
  final List<CartItem> _cartItems = [];

  CartCubit() : super(CartInitial());

  void addToCart(Products product) {
    final existingIndex = _cartItems.indexWhere((item) => item.product.id == product.id);
    if (existingIndex != -1) {
      _cartItems[existingIndex] = CartItem(
        product: product,
        quantity: _cartItems[existingIndex].quantity + 1,
      );
    } else {
      _cartItems.add(CartItem(product: product, quantity: 1));
    }
    emit(CartLoaded(List.from(_cartItems)));
  }

  void removeFromCart(int productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);
    emit(CartLoaded(List.from(_cartItems)));
  }

  void updateCartQuantity(int productId, int quantity) {
    final index = _cartItems.indexWhere((item) => item.product.id == productId);
    if (index != -1) {
      if (quantity <= 0) {
        _cartItems.removeAt(index);
      } else {
        _cartItems[index] = CartItem(
          product: _cartItems[index].product,
          quantity: quantity,
        );
      }
      emit(CartLoaded(List.from(_cartItems)));
    }
  }

  List<CartItem> getCartItems() {
    return List.from(_cartItems);
  }

  double getCartTotal() {
    return _cartItems.fold(0, (total, item) => total + item.totalPrice);
  }

  // Note: Firebase integration for orders is not implemented here due to missing firestore package.
  // This should be implemented once firestore is added to the project dependencies.
}
