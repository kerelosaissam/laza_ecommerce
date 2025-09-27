import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_ecommerce/DB/firebase/api/api_client.dart';
import 'package:laza_ecommerce/DB/firebase/api/models/detail.dart';
import 'package:laza_ecommerce/features/cubit/apistates.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ApiClient apiClient;
  List<Products> _products = [];
  List<String> _categories = [];

  ProductsCubit(this.apiClient) : super(ProductsInitial());

  Future<void> fetchProducts() async {
    emit(ProductsLoading());
    try {
      _products = await apiClient.getProducts();
      emit(ProductsLoaded(_products, categories: _categories));
    } catch (e) {
      emit(ProductsError(" $e"));
    }
  }

  Future<void> fetchCategories() async {
    try {
      _categories = await apiClient.getCategories();
      if (_products.isNotEmpty) {
        emit(ProductsLoaded(_products, categories: _categories));
      }
    } catch (e) {
      emit(CategoriesError(" $e"));
    }
  }

  Future<Products> fetchProductById(int id) async {
    try {
      // Fetch raw JSON for debugging
      final rawJson = await apiClient.getProductRaw(id);
      print('Fetched raw JSON for product $id: $rawJson');

      // Return deserialized product
      final product = Products.fromJson(rawJson);
      return product;
    } catch (e) {
      print('Error fetching product by id $id: $e');
      throw Exception("$e");
    }
  }
}
