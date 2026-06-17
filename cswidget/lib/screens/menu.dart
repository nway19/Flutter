import 'package:cswidget/screens/menu_detail.dart';
import 'package:cswidget/widgets/customMenu.dart';
import 'package:flutter/material.dart';
import '../models/menu_model.dart';

class MenuPage extends StatefulWidget {
  final String? category_name;
  const MenuPage({
    super.key,
    required this.category_name
  });

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  @override
  Widget build(BuildContext context) {
    final filter_menus = widget.category_name == null ? menus.toList() : menus.where((m)=> m.category == widget.category_name).toList();
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconButton(
                  padding: EdgeInsets.all(0),
                  constraints: BoxConstraints(),
                  style: ButtonStyle(
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap
                  ),
                  onPressed: (){Navigator.pop(context);},
                  icon: Icon(Icons.arrow_back)
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  'Choose Your Delicious Meals',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.bold
                  ),
                )
              ],
            ),
            SizedBox(
              height: 20,
            ),
            GridView.builder(
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 3/4
              ), 
              itemCount: filter_menus.length,
              itemBuilder: (context,index){
                final menu = filter_menus[index];
                return SizedBox(
                  child: CsMenuCard(
                  onClick: (){
                      Navigator.push(
                        context, 
                        MaterialPageRoute(
                          builder: (context)=>MenuDetailPage(menu: menu)
                        )
                      );
                  }, 
                  img_url: menu.img, 
                  name: menu.name, 
                  price: menu.price
                ),
                );
              }
            )
          ],
        ),
      ),
      
    );
  }
}