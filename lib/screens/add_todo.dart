  import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app_sm/models/save_task.dart';
import 'package:todo_app_sm/models/task_model.dart';

class AddTodo extends StatefulWidget {
  static const name = '/add-todo-screen';
    const AddTodo({super.key});

  @override
  State<AddTodo> createState() => _AddTodoState();
}

class _AddTodoState extends State<AddTodo> {
    @override
    Widget build(BuildContext context) {
      final TextEditingController todoTEController = TextEditingController();
      return Scaffold(
        appBar: AppBar(
          title: Text('ADD TODO'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            spacing: 16,
            children: [
              TextField(
                controller: todoTEController,
                decoration: InputDecoration(
                  hintText: 'Enter Todo'
                ),

              ),SizedBox(height: 15,),
              Container(
                width: .infinity,
                child: ElevatedButton(onPressed: (){
                  context.read<SaveTask>().addTask(TaskModel
                    (title: todoTEController.text, isDone: false));
                  todoTEController.clear();
                },
                    child: Text('Add')),
              ),
            ],
          ),
        ),


      );

    }
}
