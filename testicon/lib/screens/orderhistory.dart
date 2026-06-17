import 'package:flutter/material.dart';


class Order extends StatefulWidget {
  const Order({super.key});

  @override
  State<Order> createState() => _OrderState();
}

class _OrderState extends State<Order> {
  @override
  Widget build(BuildContext context) {
return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text('Order History'),
        backgroundColor: Colors.amber,
      ),
      body: Expanded(
        child: ListView.builder(
          itemCount: 1,
          itemBuilder:(context, index) {
            return InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/orderdetail');
              },
              child: ListTile(
                title: Text(
                  'Order ID: ir902340',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Customer'),
                    Text('Total Amount'),
                    Text('Date')
                  ],
                ),
              ),
            );
          },
        )
        
      )
    );  
  }
}