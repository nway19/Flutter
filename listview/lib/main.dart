import 'package:flutter/material.dart';

void main(){
  runApp(StateLesson());
}

class StateLesson extends StatefulWidget {
  const StateLesson({super.key});
  @override
  State<StateLesson> createState() => _StateLessonState();
}

class _StateLessonState extends State<StateLesson> {
  int num = 0;

  void increase(){
    setState(() {
      num++;
    });
  }
  void decrease(){
    setState(() {
      num--;
    });
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('StateLesson'),
          backgroundColor: Colors.amber,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$num'),
            SizedBox(
              height: 30,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: (){
                    // setState(() {
                    //   num++;
                    // });
                    increase();
                  } , 
                  child: Text('+')
                ),
                SizedBox(
                  width: 20,
                ),
                ElevatedButton(
                  onPressed: (){
                  decrease();
                },
                child: Text('-')
                )
              ],

            )
          ],
        ),
      )
    );
  }
}