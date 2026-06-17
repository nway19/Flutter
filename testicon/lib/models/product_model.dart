// import 'package:flutter/material.dart';

class ProductModel {
  final int id;
  final String name;
  final double price;
  final String imgUrl;
  final int stock;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.imgUrl,
    required this.stock,

  });

  Map<String, dynamic> toMap(){
    return{
      'id' : id,
      'name' : name,
      'price' : price,
      'imgUrl' : imgUrl,
      'stock' : stock,
    };
  }

  factory ProductModel.fromMap(Map<String,dynamic> map){
    return ProductModel(
      id: map['id'] as int, 
      name: (map['name'] ?? '') as String, 
      price: (map['price'] ?? 0) is num ? (map['price'] as num).toDouble() : 0.0, 
      imgUrl: (map['imgUrl'] ?? '') as String, 
      stock: (map['stock'] ?? 0) as int
    );
  }

}