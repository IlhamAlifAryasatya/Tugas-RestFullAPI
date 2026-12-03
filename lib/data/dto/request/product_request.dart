// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ProductRequest {
  final String name;
  final int price;

  ProductRequest(this.name, this.price);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'price': price};
  }

  factory ProductRequest.fromMap(Map<String, dynamic> map) {
    return ProductRequest(map['name'] as String, map['price'] as int);
  }

  String toJson() => json.encode(toMap());

  factory ProductRequest.fromJson(String source) =>
      ProductRequest.fromMap(json.decode(source) as Map<String, dynamic>);
}
