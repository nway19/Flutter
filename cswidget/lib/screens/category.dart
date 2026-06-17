import 'package:cswidget/screens/menu.dart';
import 'package:cswidget/widgets/customCategoryCard.dart';
import 'package:cswidget/widgets/customSearch.dart';
import 'package:flutter/material.dart';
import '../models/category_model.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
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
                      'Categories',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.bold
                      ),
                    )
                  ],
                ),
                Spacer(),
                Text(
                  'Yangon, Myanmar', 
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.red.shade900,
                    fontWeight: FontWeight.bold

                  ),
                )
              ],
            ),
            SizedBox(
              height: 10,
            ),
            CsSearchBox(hint_txt: 'Search Meals Here...'),
            SizedBox(
              height: 20,
            ),
            
            ListView.builder(
              shrinkWrap: true,
              itemCount: categories.length,
              itemBuilder:(context, index) {
                final category = categories[index];
                return CsCategoryCard(
                    img_url: category.img_url, 
                    name: category.name,
                    onClick: () {
                      Navigator.push(
                        context, 
                        MaterialPageRoute(
                          builder: (context){
                            return MenuPage(
                              category_name: category.name,
                            );
                          }
                        )
                      );
                    },                   
                );
              },
            ),
          ]
        )
      ),
      
    );
  }
}