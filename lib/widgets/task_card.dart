import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/model/todo_model.dart';
import 'package:todo_app/providers/todo_provider.dart';
import 'package:todo_app/widgets/custom_text.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({super.key, required this.task, required this.index});

  final TodoModel task;
  final int index;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.all(8),
      leading: Icon(Icons.circle_outlined),
      title: CustomText(
        text: task.task,
        fontSize: 24,
        fontWeight: FontWeight(500),
        isDone: task.isDone,
      ),
      onTap: () {
        context.read<TodoProvider>().taskStatus(index);
      },
      subtitle: CustomText(text: task.category, isDone: task.isDone),
    );
  }
}
