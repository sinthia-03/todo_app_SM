class TaskModel {
  final String title;
  bool isDone;

  TaskModel({
    required this.title,
    required this.isDone,
  });

  void isComplete(){
    isDone = !isDone;
  }
}