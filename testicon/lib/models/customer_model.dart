// import 'package:flutter/material.dart';

class CustomerModel {
  final int id;
  final String name;
  final String email;
  final String phone;

  CustomerModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone
  });

  Map<String,dynamic> toMap(){
    return {
      'id' : id,
      'name' : name,
      'email' : email,
      'phone' : phone
    };
  }

  factory CustomerModel.fromMap(Map<String, dynamic> map){
    return CustomerModel(
      id: map['id'], 
      name: map['name'], 
      email: map['email'], 
      phone: map['phone']
    );
  }
}