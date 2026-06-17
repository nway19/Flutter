import 'dart:io';

import 'package:flutter/material.dart';
import 'package:testicon/models/cart_mordel.dart';
import 'package:testicon/models/product_model.dart';
import 'package:testicon/screens/cartmanager.dart';
import 'package:testicon/services/databaseservices.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  List <ProductModel> products = [];

  Future<void> loadProducts() async{
    try{
      final data = await Databaseservices().productGetAll();
      setState(() {
        products = data;
      });
    }catch(error){
      print('Error : ${error}');
    }
  }
  @override
  void initState(){
    super.initState();
    loadProducts();
  }
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          'POS System',
          style: TextStyle(
            color: Colors.white
          )
        ),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
          padding: EdgeInsetsGeometry.all(20.0),
          child: GridView.builder(
            itemCount: products.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 20.0,
              crossAxisSpacing: 20.0,
              childAspectRatio: 0.65
            ), 
            itemBuilder:(context, index) {
              final p = products[index];
              return Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.black26,
                  ),
                  borderRadius: BorderRadius.circular(15.0)
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(15.0),
                            topRight: Radius.circular(15.0)
                          ),
                          child: Image.file(
                            File(p.imgUrl),
                            height: 130.0,
                            width: double.infinity,
                            fit: BoxFit.cover
                          ),
                        ),
                        Positioned(
                          right: 10.0,
                          top: 10.0,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 15.0,
                              vertical: 4.0
                            ),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(20.0)
                            ),
                            child: Text(
                              'Stock : ${p.stock}',
                              style: TextStyle(
                                color: Colors.white
                              ),
                            ),
                          )
                        )
                      ],
                    ),
                    
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(
                        horizontal: 15.0,
                        vertical: 8.0,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p.name,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14.0
                            )
                          ),
                          SizedBox(
                            height: 5.0,
                          ),
                          Text(
                            'Price : ${p.price}',
                            style: TextStyle(
                              fontSize: 14.0
                            ),
                          ),
                          SizedBox(
                            height: 8.0,
                          ),
                          if(p.stock <=0)
                            SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: null, 
                              child: Text(
                                'Out of Stock',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold
                                ),
                              )
                            ),
                          )
                          else
                            SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: (){
                                // CartMordel c = CartMordel(p: p);
                                setState(() {
                                  final index = CartManager.cartItems.indexWhere((item)=> item.p.id == p.id);
                                  if(index >=0){
                                    CartManager.cartItems[index].qty++;
                                  }else{
                                    CartManager.cartItems.add(
                                      CartMordel(p: p)
                                    );
                                  }
                                });
                              }, 
                              child: Text(
                                'Add to Cart',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold
                                ),
                              )
                            ),
                          ), 
                        ],
                      ),
                    )
                  ],
                ),
              );
            },
          )
        ),
      
    );
  }
}