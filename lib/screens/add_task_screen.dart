import 'package:flutter/material.dart';
import 'package:todo_app/widgets/custom_text.dart';

class AddTaskScreen extends StatelessWidget {
  const AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      builder: (context, scrollController) {
        return Card(
          child: CustomText(
            text: 'Add Task',
            color: Colors.amber,
            fontSize: 30,
          ),
        );
      },
    );
  }
}
