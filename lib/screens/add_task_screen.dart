import 'package:flutter/material.dart';
import 'package:todo_app/widgets/custom_text.dart';
import 'package:todo_app/widgets/custom_text_field.dart';
import 'package:todo_app/widgets/slide_to_act_widget.dart';

class AddTaskScreen extends StatelessWidget {
  AddTaskScreen({super.key});

  final TextEditingController titleController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SizedBox(
        height: 450,
        width: double.infinity,
        child: Column(
          children: [
            CustomText(
              text: 'Add Task',
              fontSize: 30,
              fontWeight: FontWeight(500),
              isDone: false,
            ),
            CustomTextField(controller: titleController),
            CustomTextField(controller: categoryController),
            Spacer(),

            SlideToActWidget(
              title: titleController,
              category: categoryController,
            ),
          ],
        ),
      ),
    );
  }
}
