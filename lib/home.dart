import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskapp/todo.dart';

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int counter = 0;
  late SharedPreferences prefs;

  @override
  void initState() {
    super.initState();
    loadCounter();
  }

  loadCounter() async {
    prefs = await SharedPreferences.getInstance();
    setState(() {
      counter = prefs.getInt('counter') ?? 0;
    });
  }

  incrementCounter() async{
    setState(() {
      counter++;
    });
    await prefs.setInt('counter', counter);
  }

  decrementCounter()async{
    setState(() {
      counter--;
    });
    await prefs.setInt('counter', counter);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SafeArea(
            child: Scaffold(
          backgroundColor: Colors.orange,
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 200,
                  child: Center(
                    child: Text(
                      'COUNTER APP',
                      style: TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                //SizedBox(height: 20),
                Container(
                  height: 560,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Counter: $counter',
                        style: TextStyle(fontSize: 30),
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton(
                            onPressed: decrementCounter,
                                child: Text('Decrease')),

                          ElevatedButton(
                            onPressed: incrementCounter,
                            child: Text('Increase'),
                          ),
                        ],
                      ),
                      SizedBox(height: 50,),
                      TextButton(
                        onPressed: (){
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (BuildContext context) =>
                                  Listapp()));
                        },
                        child: Container(
                            height: 50,
                            width: 150,
                            decoration: BoxDecoration(
                                color: Colors.orange,
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(30),
                                    bottomRight: Radius.circular(30),
                                    topRight: Radius.circular(30),
                                    bottomLeft: Radius.circular(30))),
                            child: Center(
                              child: Text(
                                'Todo Listapp',
                                style: TextStyle(color: Colors.white, fontSize: 20),
                              ),
                            )),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        )));
  }
}
