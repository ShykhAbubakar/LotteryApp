import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int x=4;
  Random random = Random();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Center(child: Text('Lottery App')),
          backgroundColor: Colors.teal,
        ),
        body: x==4?Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text('Your lottery winning number is : 4'),
            const SizedBox(height: 20,),
            Center(
              child: Container(
                width: 250,
                height: 500,
                color: Colors.green,
                child: const Padding(
                  padding:  EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(Icons.check_circle, size: 80, color: Colors.black,),
                      Text('Congratulations!. Your have Won \nthe Lottery', textAlign: TextAlign.center,),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ): Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text('Your lottery winning number is : 4'),
            const SizedBox(height: 20,),
            Center(
              child: Container(
                width: 300,
                height: 300,
                color: Colors.black38,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(Icons.dangerous_rounded, size: 80, color: Colors.red,),
                      Text('Sorry Try Again!. Your number is : $x '),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: (){
            x= random.nextInt(10);
            print(x);
            setState(() {

            });

          },
         child: Icon(Icons.add),
        ),
      ),
    );
  }
}

