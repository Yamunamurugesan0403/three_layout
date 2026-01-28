import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();

}

class _MyAppState extends State<MyApp> {
  String displayText='NONE';
  Alignment _alignment=Alignment.center;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.pink[100],
          title: Text('THREE LAYERS', textAlign: TextAlign.center),
        ),
        body: Column(

          children: [
            Container(
              padding: EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        displayText='YAMUNA';
                        _alignment = Alignment.centerLeft;
                      });
                    },
                    child: Text('Button A'),

                  ),
                  ElevatedButton(
                    onPressed: () {
                    setState(() {
                      displayText = 'SSCET';
                      _alignment=Alignment.center;
                    });
                    },
                    child: Text('Button B'),
                  ),
                  ElevatedButton(onPressed: (){
                    setState(() {
                      displayText='CSE';
                      _alignment=Alignment.centerRight;
                    });
                  },
                      child: Text('Button C')),
                ],
              ),
            ),
            SizedBox(height: 20,),

            Padding(
              padding: const EdgeInsets.all(10),
              child: Align( alignment: _alignment,
                  child: Text(displayText,style: TextStyle(color: Colors.deepPurple ,
                  fontSize: 20),),
              ),
            )
          ],
        ),
      ),
    );
  }
}
