import 'package:dio/dio.dart';
import 'package:laza_ecommerce/DB/firebase/api/models/detail.dart';
import 'package:retrofit/retrofit.dart';
part 'api_client.g.dart';

@RestApi(baseUrl: "https://fakestoreapi.com/")
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  @GET("/products")
  Future<List<Products>> getProducts();

  @GET("/products/{id}")
  Future<Products> getProduct(@Path("id") int id);

  // Add a method to fetch raw JSON for debugging
  @GET("/products/{id}")
  Future<Map<String, dynamic>> getProductRaw(@Path("id") int id);

  @GET("/products/categories")
  Future<List<String>> getCategories();
}




