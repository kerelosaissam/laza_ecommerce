
import 'package:laza_ecommerce/DB/firebase/api/models/detail.dart';

abstract class ProductsState {}

class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsLoaded extends ProductsState {
  final List<Products> products;
  final List<String> categories;
  ProductsLoaded(this.products, {this.categories = const []});
}

class CategoriesLoading extends ProductsState {}

class CategoriesLoaded extends ProductsState {
  final List<String> categories;
  CategoriesLoaded(this.categories);
}

class CategoriesError extends ProductsState {
  final String message;
  CategoriesError(this.message);
}

class ProductsError extends ProductsState {
  final String message;
  ProductsError(this.message);
}

// Cart States
abstract class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartItem> items;
  CartLoaded(this.items);
}

class CartError extends CartState {
  final String message;
  CartError(this.message);
}

// Cart Item Model
class CartItem {
  final Products product;
  final int quantity;

  CartItem({required this.product, required this.quantity});

  double get totalPrice => (product.price ?? 0) * quantity;
}
