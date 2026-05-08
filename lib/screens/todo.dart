import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app_sm/models/save_task.dart';
import 'package:todo_app_sm/screens/add_todo.dart';

class Todo extends StatelessWidget {
  static const name = '/todo-screen';
  const Todo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('TODO APP'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){

        Navigator.pushNamed(context, AddTodo.name);
      },
        child: Icon(Icons.add),
      ),
      body: Consumer<SaveTask>(builder: (context, task, child){
        return ListView.builder( itemCount: task.tasks.length,
            itemBuilder: (BuildContext context,index){
          return ListTile(
            title: Text(task.tasks[index].title,style: TextStyle(
                decoration: task.tasks[index].isDone ? TextDecoration.lineThrough : TextDecoration.none),),
            trailing: Wrap(
              children: [
                Checkbox(value: task.tasks[index].isDone,
                    onChanged:(_){
                  context.read<SaveTask>().cheakTask(index);
                    }),
                IconButton(onPressed: (){
                  context.read<SaveTask>().delete(task.tasks[index]);
                },
                    icon: Icon(Icons.delete))
              ],
            ),
          );
          
        });
      }),


    );
  }
}
