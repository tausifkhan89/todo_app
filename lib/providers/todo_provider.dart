import 'package:flutter/material.dart';
import 'package:todo_app/model/todo_model.dart';

class TodoProvider extends ChangeNotifier {
  List<TodoModel> _tasks = [
    TodoModel(task: 'Padhai', category: 'Study'),
    TodoModel(task: 'Sabzi bhaji lana hai', category: 'Grocery'),
    TodoModel(task: 'Learn Dart', category: 'Programming'),
  ];

  List<TodoModel> get tasks => _tasks;

  void addTask(String task, String category) {
    _tasks.add(TodoModel(task: task, category: category));
    notifyListeners();
  }

  void taskStatus(int value) {
    _tasks[value].isDone = !_tasks[value].isDone;
    notifyListeners();
  }
}
