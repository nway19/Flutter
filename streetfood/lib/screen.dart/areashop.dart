import 'package:flutter/material.dart';
import './menus.dart';

class Areashop extends StatefulWidget {

  final String area;
  final List shops;

  const Areashop({
    super.key,
    required this.area,
    required this.shops
});

  @override
  State<Areashop> createState() => _AreashopState();
}

class _AreashopState extends State<Areashop> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        leading: BackButton(
          onPressed: (){
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Area: ${widget.area}',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold
          ),  
        ),
        actions: [
          IconButton(
            onPressed: (){}, 
            icon: Icon(
              Icons.grid_3x3
            )
          )
        ],
        
      ),
      body:  Expanded(
        child: Column(
          children: [
            Container(
              color: Colors.orange,
              padding: EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 15
              ),
              child: TextFormField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,

                  ),
                  suffixIcon: Icon(
                    Icons.search,
                    color: Colors.black,
                    size: 20
                  ),
                  hint: Text('Search shops or food type ...',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey
                    ),
                  )
                ),
              ),
            ),
            
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(20),
                itemCount: widget.shops.length,
                itemBuilder:(context, index) {
                  final shop = widget.shops[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context, 
                        MaterialPageRoute(
                          builder: (context) {
                            return MenuPage(
                              shop: shop
                            );
                          },
                        )
                      );
                    },
                    child: Ink(
                      padding: EdgeInsets.symmetric(
                        vertical: 10
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(10),
                            child: Image.network(
                              shop.photo,
                              width: 120,
                              height: 120,
                              fit: BoxFit.cover
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                shop.shop_name,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16, 
                                ),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Container(
                                padding: EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: Colors.orange.shade200
                                ),
                                child: Text(
                                  shop.food_type,
                                  style: TextStyle(
                                    color: Colors.orange.shade900,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500
                                  ),
                                ),

                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.price_change,
                                    size: 14,
                                    color: Colors.grey.shade500,
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Text(
                                    shop.price_range,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey.shade500
                                    ),
                                  )
                                ],
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.location_pin,
                                        size: 14,
                                        color: Colors.grey.shade500,
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Text(
                                        shop.area,
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey.shade500
                                        ),
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    width: 50,
                                  ),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.star,
                                        color: Colors.orange
                                      ),
                                      Text(
                                        shop.rating.toString(),
                                        style: TextStyle(
                                          fontSize: 14
                                        )
                                      ),
                                      
                                    ],
                                  )
                                ],
                              ),

                            ],
                          )
                          
                        ],
                      ),
                    ),
                  );
                },   
            
            )       )

          ],
        )
      
      )
    );
  }
}