import 'package:flutter/material.dart';
import 'package:streetfood/services/api_services.dart';
import 'screen.dart/areashop.dart';

void main(){
  runApp(StreetFood());
}

class StreetFood extends StatelessWidget {
  const StreetFood({super.key});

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
        toolbarHeight: 190,
       // titleSpacing: 0.0,
       // centerTitle: false,
       // automaticallyImplyActions: false,
        flexibleSpace: Container(
          margin: EdgeInsets.all(0),
          padding: EdgeInsets.all(20.0),
          width: double.infinity,
          decoration: BoxDecoration(
            color :Colors.orange,
            borderRadius: BorderRadiusDirectional.vertical(
              bottom: Radius.circular(35),
            )
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.location_pin,
                    color: Colors.white,
                    size: 14,
                  ),
                  SizedBox(
                    width: 5.0,
                  ),
                  Text(
                    'Yangon Myanmar',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.normal,
                      color: Colors.white70,
                    ),
                  ),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.white38
                    ),
                    child: Icon(
                      Icons.account_circle,
                      color: Colors.white
                    )
                  )
                ],
              ),
              SizedBox(
                height: 14,
              ),
              Text(
                'Yangon Street Food',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                'Find the best local flavors near you',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              TextFormField(
                decoration: InputDecoration(
                  prefixIcon: Icon(
                    Icons.search_outlined,
                    color: Colors.grey.shade300,
                    size: 12
                  ),
                  hint: Text('Search shops or areas....',
                    style: TextStyle(
                      fontSize: 12
                    )
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius:BorderRadius.circular(20)
                  )
                ),
                
              )
            ],
          ) ,
        ),
      ),
      body: Container(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            Text(
              'Selected Area',
              
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              )
            ),
            SizedBox(
              height: 20,
            ),
            FutureBuilder(
              future: getShops(), 
              builder:(context, snapshot) {
                if(snapshot.connectionState == ConnectionState.waiting){
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                }
                if(snapshot.hasError){
                  return Center(
                    child: Text('Error Message: ${snapshot.error}'),
                  );
                }
                final shops = snapshot.data ?? [];

                final locations = shops.map((s)=>s.area).toSet().toList();
                
                return Expanded(
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 8.0,
                      mainAxisSpacing: 8.0
                      ), 
                    itemCount: locations.length,
                    itemBuilder:(context, index) {
                      String area_name = locations[index];
                      var bg_colors = [Colors.red,Colors.yellow,Colors.orange,Colors.blue,Colors.green,Colors.purple];
                      int shop_count = shops.where((s)=> s.area==area_name).length;
                      return InkWell(
                        onTap: (){
                          List areashops = shops.where((s)=>s.area ==area_name).toList();
                          Navigator.push(
                            context, 
                            MaterialPageRoute(builder: (context)=>Areashop(
                              area: area_name,
                              shops: areashops
                            ))
                          );
                        },
                        child: Ink(
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color:bg_colors[index % bg_colors.length],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.settings_applications,
                                color:Colors.white
                              ),
                              Spacer(),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    area_name,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14
                                    ),
                                  ),
                                  Text(
                                    area_name,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.normal,
                                      fontSize: 12
                                    ),
                                  ),
                                  Text(
                                    '$shop_count'
                                    ,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color:Colors.white
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      );
                    },           
                  )
                );
                
              },
            ),
            
          ],
        ),
      )
    );
  }
}