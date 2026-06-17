import 'package:cswidget/screens/category.dart';
import 'package:cswidget/screens/menu.dart';
import 'package:cswidget/widgets/customButton.dart';
import 'package:cswidget/widgets/customCategory.dart';
import 'package:cswidget/widgets/customSearch.dart';
import 'package:flutter/material.dart';
import '../models/category_model.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;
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
                    CircleAvatar(
                      radius: 15,
                      backgroundImage: NetworkImage('https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973461_1280.png'),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      'Nway Zin Oo',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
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
            Container(
              padding: EdgeInsets.all(20),
              width: double.infinity,
              // height: 130,
              decoration: BoxDecoration(
                color: Colors.red.shade900,
                borderRadius: BorderRadius.circular(10)
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'The Fastest',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.normal
                    ),
                  ),
                  Text(
                    'Food Delivery',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  CsButton(
                    btn_label: 'Order Now', 
                    onClick: (){
                      Navigator.push(
                        context, 
                        MaterialPageRoute(
                          builder: (context)=> MenuPage(category_name: null) 
                        )
                      );
                    }
                  )
                ],
              )
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              children: [
                Text(
                  'Categories',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold
                  ),
                ),
                Spacer(),
                TextButton(
                  onPressed: (){
                    Navigator.push(
                      context, 
                      MaterialPageRoute(
                        builder: (context){
                          return CategoryPage();
                        }
                      )
                    );
                  }, 
                  child: Text(
                    'View all', 
                    style: TextStyle(
                      color: Colors.red.shade900,
                      fontSize: 14,
                    ),
                  )
                )
              ],
            ),
            SizedBox(
              height: 20,
            ),
            
            SizedBox(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder:(context, index) {
                  final category = categories[index];
                  return CsCategory(
                    cat_name: category.name, 
                    icon_url: category.icon_url,
                    onClick: (){
                      Navigator.push(
                        context, 
                        MaterialPageRoute(
                          builder:(context) {
                            return MenuPage(
                              category_name: category.name
                            );
                          },
                        )
                      );
                    },
                  );
                }, 
              ),
            ),
            
            SizedBox(
              height: 20,
            ),

            Text(
              'Popular Today',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold
              ),
            ),

            SizedBox(
              height: 10,
            ),

            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(20),
              child: Image.network('https://cdn.pixabay.com/photo/2023/05/20/09/49/ai-generated-8006213_1280.jpg',
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover
              ),
            )

          ],
        ),
      ),
      // bottomNavigationBar: CsBNav(
      //   onClick: (index){
      //     setState(() {
      //       currentIndex = index;
      //     });
      //   },
      //   index_no: currentIndex,

      // ),

    );
  }
}