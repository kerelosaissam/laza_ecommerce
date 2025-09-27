import 'package:json_annotation/json_annotation.dart';
import 'package:laza_ecommerce/DB/firebase/api/models/detail.dart';
part 'productmodel.g.dart';
@JsonSerializable()

class Productprice {
	List<Products>? products;
	int? total;
	int? skip;
	int? limit;

	Productprice({this.products, this.total, this.skip, this.limit});
  

  factory Productprice.fromJson(Map<String, dynamic> json) =>
      _$ProductpriceFromJson(json);

  Map<String, dynamic> toJson() => _$ProductpriceToJson(this);
  }
