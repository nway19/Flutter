import 'package:flutter/material.dart';

void main(){
  runApp(YhaStore());
}

class YhaStore extends StatelessWidget {
  const YhaStore({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('YHA Store',
            style: TextStyle(
              fontSize: 20,
              color: Colors.black,
              fontWeight: FontWeight.bold
              ),
            ),
          backgroundColor: Colors.orange,
          centerTitle: false,
          ),
          body: Container(
              width: double.infinity,
              color: Colors.grey.shade200,
              padding: EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Image.network('https://cdn.pixabay.com/photo/2016/06/20/13/16/greengrocers-1468809_1280.jpg',
                        width: double.infinity,
                        height: 220,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        top: 10,
                        right: 10,
                        child: Container(
                          padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                          //color: Colors.orange,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.orange,
                          ),
                          child: Text('10% OFF', 
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.white
                          ),),
                        ),
                      )
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.only(top: 15, bottom: 8),
                    child: Text('Cara Orange',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.only(bottom: 15),
                    child: Text('10000 MMk',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    height: 120,
                    alignment: Alignment.topCenter,
                    padding: EdgeInsets.all(10),
                    margin: EdgeInsets.only(bottom: 30),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: const Color.fromARGB(66, 158, 158, 158),
                          spreadRadius: 4,
                          blurRadius: 5,
                          offset: Offset(0,0)
                        )
                      ]
                    ),
                    child: Text('Cara cara oranges, often called the "pink navel" are a unique and delicious citrus fruit. They are a type of natural orange but with a distinct pinkish-red flesh.',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                    )
                    )
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        padding: EdgeInsets.fromLTRB(20, 5, 20, 5),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(30),
                          
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.add_shopping_cart_rounded,
                              size: 18,
                              color: Colors.white,
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text('Add to Cart', 
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.white
                              )
                            )
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.fromLTRB(20, 5, 20, 5),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(30),
                          
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.favorite_outline_rounded,
                              size: 16,
                              color: Colors.white,
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text('Favourite', 
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.white
                              )
                            )
                          ],
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
        ),
      );
  }
}