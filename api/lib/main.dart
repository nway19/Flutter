
import 'package:flutter/material.dart';
import './services/book_api_service.dart';
import 'package:url_launcher/url_launcher.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home()
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Book Library', 
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold
          ),
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
            child: Icon(
            Icons.refresh
            ),
          )
        ],
      ),

      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderSide: BorderSide.none
                ),
                hint: Text(
                  'Search books......',
                  style: TextStyle(
                    fontSize: 14,
                  ),
                ),
                prefixIcon: Icon(
                  Icons.search_outlined,
                  size: 20,
                )
              ),
            ),
            FutureBuilder(
              future: getbooks(), 
              builder: (context, snapshot) {
                if(snapshot.connectionState == ConnectionState.waiting){
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if(snapshot.hasError){
                  return Center(
                    child: Text('Error: ${snapshot.error}')
                  );
                }

                final books = snapshot.data ?? [];

                return Expanded(
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 15,
                      crossAxisSpacing: 15,
                      childAspectRatio: 1
                    ), 
                    itemCount: books.length,
                    itemBuilder: (context, index) {
                      final book = books[index];
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade300,
                              blurRadius: 3.5,
                              spreadRadius: 2.5
                            ) 
                          ]
                          
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: double.infinity,
                              height: 250,
                              child: Image.network(
                                book.book_img,
                                //width: double.infinity,
                                //height: 200,
                                fit: BoxFit.contain,
                                errorBuilder:(context, error, stackTrace) {
                                  return Image.asset(
                                    '../assets/images/book_cover.jpg',
                                    
                                  // width: double.infinity,
                                  fit: BoxFit.contain,
                                  );
                                },
                              ),
                            ),
                            Spacer(),
                            Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20)
                              ),
                              
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    book.book_name, 
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),  
                                  ),
                                  SizedBox(
                                    height: 10
                                  ),
                                  Text(
                                    'Pages: ${book.book_page}', 
                                    style: TextStyle(
                                      // fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),  
                                  ),

                                  Text(
                                    'Size: ${book.book_size}', 
                                    style: TextStyle(
                                      // fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),  
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Row(
                                    // crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: ElevatedButton.icon(
                                          onPressed: (){
                                            launchUrl(Uri.parse(book.book_download));
                                          }, 
                                          label: Text(
                                            'Download',
                                            style: TextStyle(
                                              color: Colors.white
                                            ),
                                          ),
                                          icon: Icon(
                                            Icons.download,
                                            size: 16,
                                            color: Colors.white,
                                          ),
                                          style: ElevatedButton.styleFrom(
                                            // padding:EdgeInsets.symmetric(
                                            //   horizontal: 10,
                                            //   vertical: 5
                                            // ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadiusGeometry.circular(10)
                                            ),
                                            backgroundColor: Colors.blue
                                          ),
                                        )
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Expanded(
                                        child: ElevatedButton.icon(
                                          onPressed: (){
                                            launchUrl(Uri.parse(book.book_read));
                                          }, 
                                          label: Text(
                                            'Read',
                                            style: TextStyle(
                                              color: Colors.white
                                            ),
                                          ),
                                          icon: Icon(
                                            Icons.read_more,
                                            size: 16,
                                            color: Colors.white,
                                          ),
                                          style: ElevatedButton.styleFrom(
                                            // padding:EdgeInsets.symmetric(
                                            //   horizontal: 10,
                                            //   vertical: 5
                                            // ),
                                            backgroundColor: Colors.green,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadiusGeometry.circular(10)
                                            ), 
                                          ),
                                        ),
                                      )
                                    ],
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      );
                    },

                  )
                );

              },
            )
          ],
        ),
      )
    );
  }
}