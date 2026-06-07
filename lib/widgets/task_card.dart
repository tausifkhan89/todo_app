import 'package:flutter/material.dart';
import 'package:todo_app/model/todo_model.dart';
import 'package:todo_app/widgets/custom_text.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({super.key, required this.task});

  final TodoModel task;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 0.5,
              offset: Offset(-1, 1),
              spreadRadius: 1,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.circle_outlined, color: Colors.black26),
              ),
              Column(
                crossAxisAlignment: .start,
                children: [
                  CustomText(
                    text: task.task,
                    fontSize: 24,
                    fontWeight: FontWeight(500),
                  ),
                  CustomText(
                    text: task.category,
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
