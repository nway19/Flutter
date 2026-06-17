import 'package:flutter/material.dart';
import 'package:testicon/models/customer_model.dart';
import 'package:testicon/screens/cartmanager.dart';
// import 'package:testicon/services/databaseservices.dart';

class Ordersummary extends StatefulWidget {

  const Ordersummary({super.key,});

  @override
  State<Ordersummary> createState() => _OrdersummaryState();
}

class _OrdersummaryState extends State<Ordersummary> {
  List <CustomerModel> cus = [];
  CustomerModel? selectedCus;

  @override

  
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Order Summary'),
        centerTitle: false,
        backgroundColor: Colors.orange,
      ),
      body:Padding(
        padding: EdgeInsetsGeometry.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.black12,
                  width: 0.8
                ),
              ),
              padding: EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Customer', style: TextStyle(fontWeight: FontWeight.bold),),
                  SizedBox(
                    height: 5.0,
                  ),
                  Text('customer name'),
                  SizedBox(
                    height: 5.0,
                  ),
                  Divider(
                    color: Colors.black12,
                    thickness: 1.0,
                    // indent: ,
                    // endIndent: ,
                  ),
                  SizedBox(
                    height: 5.0,
                  ),
                  Text('Total Amount', style: TextStyle(fontWeight: FontWeight.bold),),
                  SizedBox(
                    height: 5.0,
                  ),
                  Text('8450 MMK', style:TextStyle(fontSize: 18,color: Colors.orange),),
                ],
              ),
            ),
            SizedBox(
              height: 10.0,
            ),
            Text('Items in Cart', style: TextStyle(fontWeight: FontWeight.bold),),
            SizedBox(
              height: 10.0,
            ),
            Expanded(
              child: ListView.separated(
                itemCount: CartManager.cartItems.length,
                itemBuilder: (context, index) {
                  final item = CartManager.cartItems[index];
                  return ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10.0),
                      side: BorderSide(
                        color: Colors.black12,
                        width: 1.0
                      )
                    ),
                    title: Text(item.p.name,style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                      'Quantity: ${item.qty}'
                    ),
                    trailing: Text('${item.calSubtotal()} MMK'),
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: 10.0);
                },
              )
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10.0)
                )
              ),
              onPressed: (){
                //database function
              },
              child: Text('Pay & Complete Order')
            ),
            )
          ],
        ),
      ),
                          
      
    );
  }
}