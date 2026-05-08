import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app_sm/app_router.dart';
import 'package:todo_app_sm/screens/todo.dart';

import 'models/save_task.dart';

void main() {
  runApp(ChangeNotifierProvider(create: (BuildContext context)=> SaveTask(),
      child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
      ),
      routes: AppRouter.routes,
      initialRoute: Todo.name,
    );
  }
}


