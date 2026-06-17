import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    // print(size);
    // final fontColor = size.width > 500 ? Colors.yellow : Colors.white;
    // final fontSize = size.width > 500 ? 32.0 : 16.0;
    // final boxColor = size.width >500 ? Colors.green: Colors.red;
     final boxWidth = size.width < 600 ? double.infinity : 200.0;
    // final boxHeight = size.width >500 ? 400.0 : 200.0;

    final mode =  MediaQuery.of(context).orientation;


    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Responsive Lesson',
            style: TextStyle(
              color: Colors.white
            ),
          ),
          centerTitle: false,
          backgroundColor: Colors.deepOrange,
        ),
        body: Builder(
          builder: (context){
            return mode == Orientation.portrait 
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                // crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                    Container(
                    width: boxWidth,
                    height: 200,
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Text(
                        'This is a box',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          // fontWeight: FontWeight.normal
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Container(
                    width: boxWidth,
                    height: 200,
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Text(
                        'This is a box',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          // fontWeight: FontWeight.normal
                        ),
                      ),
                    ),
                  
                ]
              ): 
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                // crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                    Container(
                    width: 200,
                    height: 200,
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Text(
                        'This is a box',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          // fontWeight: FontWeight.normal
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 30,
                    ),
                    Container(
                    width: 200,
                    height: 200,
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Text(
                        'This is a box',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          // fontWeight: FontWeight.normal
                        ),
                      ),
                    ),
                ]
              );

          },
        )
      )
    );
  }
}