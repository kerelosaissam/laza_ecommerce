import 'package:json_annotation/json_annotation.dart';
import 'package:laza_ecommerce/DB/firebase/api/models/detail.dart';
part 'products_response.g.dart';

@JsonSerializable()
class ProductsResponse {
  final List<Products> products;

  ProductsResponse({required this.products});

  factory ProductsResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ProductsResponseToJson(this);
}
