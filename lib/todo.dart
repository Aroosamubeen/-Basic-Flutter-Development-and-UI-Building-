import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskapp/taskapp.dart';

class Listapp extends StatefulWidget {
  const Listapp({super.key});

  @override
  State<Listapp> createState() => _ListappState();
}

class _ListappState extends State<Listapp> {
  List<String> tasks = [];
  late SharedPreferences prefs;
  TextEditingController taskController = new TextEditingController();

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  loadTasks() async {
    prefs = await SharedPreferences.getInstance();
    setState(() {
      tasks = prefs.getStringList('tasks') ?? [];
    });
  }

  addTask() async {
    if (taskController.text.isNotEmpty) {
      setState(() {
        tasks.add(taskController.text);
        taskController.clear();
      });
      await prefs.setStringList('tasks', tasks);
    }
  }

  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                Container(
                  height: 200,
                  color: Colors.orange,
                  child: Center(
                    child: Text(
                      'TODO LIST APP',
                      style: TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                    Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: TextField(
                    controller: taskController,
                    decoration: InputDecoration(
                      labelText: 'Task',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: addTask,
                  child: Container(
                      height: 45,
                      width: 200,
                      decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(30),
                              bottomRight: Radius.circular(30),
                              topRight: Radius.circular(30),
                              bottomLeft: Radius.circular(30))),
                      child: Center(
                        child: Text(
                          'Add Task',
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                      )),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(tasks[index]),
                      );
                    },
                  ),
                ),
                    TextButton(
                      onPressed: (){
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (BuildContext context) =>
                                MyApp()));
                      },
                      child: Container(
                          height: 40,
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
                              'Task Screen',
                              style: TextStyle(color: Colors.white, fontSize: 20),
                            ),
                          )),
                    ),

              ]),

          ),
        ),
      ),
    );
  }
}
