import 'package:flutter/material.dart';
import 'package:testicon/models/customer_model.dart';
import 'package:testicon/screens/cartmanager.dart';
import 'package:testicon/services/databaseservices.dart';

class AddToCart extends StatefulWidget {
  const AddToCart({super.key,});

  @override
  State<AddToCart> createState() => _AddToCartState();
}

class _AddToCartState extends State<AddToCart> {
  List <CustomerModel> cus = [];
  CustomerModel? selectedCus;

  Future<void> loadCus() async{
    try{
      final data = await Databaseservices().cusGetAll();
      setState(() {
        cus = data;
        if(cus.isNotEmpty){
          selectedCus = cus.first;
        }
      });
    }catch(error){
      print('Error : ${error}');
    }
  }

  @override

  void initState(){
    super.initState();
    loadCus();
  }
  Widget build(BuildContext context) {
    double cartTotalAmount = 0.0;
    for(var item in CartManager.cartItems){
      cartTotalAmount += item.calSubtotal();
    }
    return Scaffold(
      appBar: AppBar(
        title: Text('Add to Cart'),
        centerTitle: false,
        backgroundColor: Colors.orange,
      ),
      body:Padding(
        padding: EdgeInsetsGeometry.all(15.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<CustomerModel>(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0)
                )
              ),
              initialValue: selectedCus,
              isExpanded: true,
              icon: Icon(Icons.arrow_drop_down),
              items: cus.map((c)=> DropdownMenuItem<CustomerModel>(
              value: c,
              child: Text(c.name)
            )).toList(), // customers
              onChanged: (value){
                setState(() {
                  selectedCus = value;
                });
              }
            ),
            SizedBox(
              height: 10.0,
            ),
            Expanded(
              child: ListView.separated(
                
                itemCount: CartManager.cartItems.length,
                itemBuilder: (context, index) {
                  final item = CartManager.cartItems[index];
                  double price = item.calSubtotal();
                  return ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10.0),
                      side: BorderSide(
                        color: Colors.black12,
                        width: 0.8
                      )
                    ),
                    title: Text(item.p.name,style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(onPressed: (){
                          setState(() {
                            item.qty --;
                            if(item.qty == 0){
                              CartManager.cartItems.removeAt(index);
                            }
                            
                          });
                        }, icon: Icon(Icons.remove)),
                        Text('${item.qty}'),
                        IconButton(onPressed: (){
                          setState(() {
                            item.qty++;
                          });
                        }, icon: Icon(Icons.add))
                      ],
                    ),
                    trailing: Text('$price'),
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: 10.0);
                },
              )
            )
          ],
        ),
      ),
                          
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(15.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total:', style: TextStyle(fontWeight: FontWeight.bold),),
                Text('${cartTotalAmount.toString()} MMK')
              ],
            ),
            SizedBox(
              height: 10.0,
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
                  Navigator.pushNamed(context, '/ordersummary');
                },
                child: Text('Proceed to Check Out')
              ),
            )
          ],
        ),
      ),
    );
  }
}