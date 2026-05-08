import 'package:flutter/cupertino.dart';
import 'package:todo_app_sm/models/task_model.dart';

class SaveTask extends ChangeNotifier{
  final List<TaskModel> _tasks = [];

  List<TaskModel> get tasks => _tasks;

  void addTask(TaskModel task ){
    tasks.add(task);
    notifyListeners();

  }
  void delete(TaskModel task){
    tasks.remove(task);
    notifyListeners();
  }

  void cheakTask(int index){
    tasks[index].isComplete();
    notifyListeners();

  }

}