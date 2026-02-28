import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:taskapp/splach.dart';
import 'package:taskapp/taskapp.dart';
import 'package:taskapp/todo.dart';

import 'home.dart';

void main() {
  runApp(const task());
}

class task extends StatelessWidget {
  const task({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:splach(),
    );
  }
}
