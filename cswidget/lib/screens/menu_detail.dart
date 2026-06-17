import 'package:cswidget/models/menu_model.dart';
import 'package:flutter/material.dart';

class MenuDetailPage extends StatefulWidget {
  final Menu menu;
  const MenuDetailPage({
    super.key,
    required this.menu
    });

  @override
  State<MenuDetailPage> createState() => _MenuDetailPageState();
}

class _MenuDetailPageState extends State<MenuDetailPage> {
  int menu_quantity = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              Image.network(widget.menu.img,width:double.infinity,height: 300,fit: BoxFit.cover,),
              Positioned(
                top:20,
                left:20,
                child: IconButton.outlined(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                  ),
                  onPressed:(){
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back_rounded,color: Colors.red.shade900,size:16)
                )
              )
            ],
          ),
          Expanded(
            child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      widget.menu.name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        IconButton.outlined(
                          constraints: BoxConstraints(
                            maxWidth: 25,
                            maxHeight: 25
                          ),
                          padding: EdgeInsets.all(0),
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(5),
                              side: BorderSide(
                                color: Colors.black,
                                width: 0.5,
                              )
                            )
                          ),
                          onPressed: (){
                            setState(() {
                              menu_quantity> 1? menu_quantity-- : menu_quantity=menu_quantity;
                            });
                          }, 
                          icon: Icon(Icons.remove),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Container(
                          width: 25,
                          height: 25,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color:Colors.black,
                              width: 0.5,

                            )
                          ),
                          child: Text(
                            menu_quantity.toString(),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        IconButton.outlined(
                          constraints: BoxConstraints(
                            maxHeight: 25,
                            maxWidth: 25
                          ),
                          padding: EdgeInsets.all(0),
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(5),
                              side: BorderSide(
                                color: Colors.black,
                                width: 0.5,
                              )
                            )
                          ),
                          onPressed: (){
                            setState(() {
                              menu_quantity++;
                            });
                          }, 
                          icon: Icon(Icons.add),

                        )

                      ],
                    )
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
                Text(
                  widget.menu.price.toString(),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.red.shade900
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  'Description',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14
                  ),
                ),
                Text(
                  'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
                  style: TextStyle(
                    fontWeight: FontWeight.normal,
                    fontSize: 14
                  ),
                ),
                SizedBox(
                  height: 150,
                ),
                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: (){}, 
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(20),
                        side: BorderSide(
                          color: Colors.transparent
                        )
                      ),
                      backgroundColor: Colors.red.shade900,
                    ),
                    child: Text(
                      'Add to Card',
                      style: TextStyle(
                        fontSize: 18,
                        color:Colors.white
                      )
                    )
                  ),
                )

              ],
            ),
          ) 
          
          )
        ],
      )
    );
  }
}
