import 'package:flutter/material.dart';
import '../models/shop.dart';

class MenuPage extends StatefulWidget {
  final Shop shop;
  const MenuPage({
    super.key,
    required  this.shop,
  });

  


  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          // automaticallyImplyActions: false,
          automaticallyImplyLeading: false,
          toolbarHeight: 250,
          flexibleSpace: Stack(
            children: [
              Image.network(
                widget.shop.photo,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover
              ),
              Positioned(
                left: 10,
                top: 10,
                child: Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(76, 0, 0, 0),
                    borderRadius: BorderRadius.circular(50)
                  ),
                  child: IconButton(
                    onPressed: (){
                      Navigator.pop(context);
                    }, 
                    icon: Icon(Icons.arrow_back, color: Colors.white),
                    
                  )
                )
              )
              
            ],
          ) ,
        ),

        body: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      widget.shop.shop_name,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.orange
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(Icons.star, color: Colors.white,size:14),
                          SizedBox(
                            width: 5,
                          ),
                          Text('${widget.shop.rating}', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),)
                        ],
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 5,
                  childAspectRatio: 2/0.8,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            spreadRadius: 2,
                            offset: Offset(0, 4),
                          )
                        ]
                      ),
                      child: ListTile(
                        leading: Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.deepOrange.shade100,
                          ),
                          child: Icon(Icons.type_specimen, color: Colors.deepOrange, size: 16,),
                        ),
                        title: Text(
                          'Food Type',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey
                          ),
                        ),
                        subtitle: Text(
                          widget.shop.food_type,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12
                          ),
                        ),
                      ),
                    ),
                    Container(

                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            spreadRadius: 2,
                            offset: Offset(0, 4),
                          )
                        ]
                      ),
                      child: ListTile(
                        leading: Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.deepOrange.shade100,
                          ),
                          child: Icon(Icons.location_pin, color: Colors.deepOrange, size: 16,),
                        ),
                        title: Text(
                          'Area',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey
                          ),
                        ),
                        subtitle: Text(
                          widget.shop.area,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12
                          ),
                        ),
                      ),
                    ),
                    Container(

                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            spreadRadius: 2,
                            offset: Offset(0, 4),
                          )
                        ]
                      ),
                      child: ListTile(
                        leading: Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.deepOrange.shade100,
                          ),
                          child: Icon(Icons.money_rounded, color: Colors.deepOrange, size: 16,),
                        ),
                        title: Text(
                          'Price',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey
                          ),
                        ),
                        subtitle: Text(
                          widget.shop.price_range,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12
                          ),
                        ),
                      ),
                    ),
                    Container(

                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            spreadRadius: 2,
                            offset: Offset(0, 4),
                          )
                        ]
                      ),
                      child: ListTile(
                        leading: Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.deepOrange.shade100,
                          ),
                          child: Icon(Icons.star, color: Colors.deepOrange, size: 16,),
                        ),
                        title: Text(
                          'Rating',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey
                          ),
                        ),
                        subtitle: Text(
                          '${widget.shop.rating}/5.0',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                Text('Location', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
                SizedBox(
                  height: 10,
                ),
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        spreadRadius: 2,
                        offset: Offset(0,4 )
                      )
                    ]
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.green.shade100
                        ),
                        child: Icon(Icons.map, color: Colors.green,),

                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        widget.shop.address,
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: widget.shop.menus.length,
                    itemBuilder: (context, index) {
                      return Container(
                        padding: EdgeInsets.all(10),
                        margin: EdgeInsets.symmetric(
                          vertical: 10
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 12,
                              spreadRadius: 2,
                              offset: Offset(0, 1)
                            )
                          ]
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.network(
                              widget.shop.menus[index].img,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                  Text(
                                    widget.shop.menus[index].name,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14
                                    )
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Text(
                                    widget.shop.menus[index].description,
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 5,
                                      horizontal: 10
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.deepOrange.shade100,
                                      borderRadius: BorderRadius.circular(15)
                                    ),
                                    child: Text(
                                      '${widget.shop.menus[index].price}',
                                      style: TextStyle(
                                        color: Colors.deepOrange
                                      ),
                                    ),
                                  )
                              ],
                            )
                          ],
                          // childe: 
                          // title: 
                          // ),
                          // subtitle: Text(
                          //   widget.shop.menus[index].description,
                          //   style: TextStyle(
                          //     color: Colors.grey,
                          //     fontSize: 12,
                          //   ),
                          // ),

                          // trailing: Container(
                          //   padding: EdgeInsets.all(5),
                          //   decoration: BoxDecoration(
                          //     color: Colors.deepOrange.shade300,
                          //     borderRadius: BorderRadius.circular(15)
                          //   ),
                          //   child: Text(
                          //     '{widget.shop.menus[index].price}',
                          //     style: TextStyle(
                          //       color: Colors.deepOrange
                          //     ),
                          //   ),
                          ),
                        
                      );
                    },
                  )
                
                
              ],
            ),
          )
        )
    );
  }
}