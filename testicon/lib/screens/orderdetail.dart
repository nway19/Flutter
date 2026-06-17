import 'package:flutter/material.dart';


class OrderDetail extends StatefulWidget {
  const OrderDetail({super.key});

  @override
  State<OrderDetail> createState() => _OrderDetailState();
}

class _OrderDetailState extends State<OrderDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text('Order Detail'),
        backgroundColor: Colors.amber,
      ),

      body: ListView(
        padding: EdgeInsets.all(20.0),
        children: [

          Container(
            padding: EdgeInsets.all(15.0),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Order ID: 001'),
                SizedBox(height: 5),
                Text('Customer Name: John Doe'),
                SizedBox(height: 5),
                Text('Amount: 25000'),
                SizedBox(height: 5),
                Text('Order Date: 2026-06-15'),
              ],
            ),
          ),

          SizedBox(height: 20),

          Text(
            "Order Items",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),

          SizedBox(height: 10),

          ListView.builder(
            itemCount: 3,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return ListTile(
                title: Text('Product Name $index'),
                subtitle: Text('Qty: 1'),
                trailing: Text('Price'),
              );
            },
          ),
        ],
      ),
    );
  }
}