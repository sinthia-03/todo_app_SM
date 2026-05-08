import 'package:flutter/cupertino.dart';
import 'package:todo_app_sm/screens/add_todo.dart';
import 'package:todo_app_sm/screens/todo.dart';

class AppRouter {
  static Map<String, WidgetBuilder> get routes =>{
    Todo.name:(_)=> const Todo(),
    AddTodo.name:(_)=>const AddTodo(),

  };
}