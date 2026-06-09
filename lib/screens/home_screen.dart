import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/providers/todo_provider.dart';
import 'package:todo_app/screens/add_task_screen.dart';
import 'package:todo_app/widgets/custom_text.dart';
import 'package:todo_app/widgets/task_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Column(
              crossAxisAlignment: .start,
              children: [
                CustomText(
                  isDone: false,
                  text: 'Today',
                  fontSize: 30,
                  fontWeight: FontWeight(600),
                ),
                Consumer<TodoProvider>(
                  builder: (context, todoProvider, child) {
                    return CustomText(
                      isDone: false,
                      text: '${todoProvider.tasks.length} Tasks remaining',
                      color: Colors.black45,
                    );
                  },
                ),
              ],
            ),
            Consumer<TodoProvider>(
              builder: (context, todoProvider, child) {
                return Expanded(
                  child: ListView.builder(
                    itemCount: todoProvider.tasks.length,
                    itemBuilder: (context, index) {
                      return TaskCard(
                        task: todoProvider.tasks[index],
                        index: index,
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,

            builder: (context) {
              return AddTaskScreen();
            },
          );
        },
      ),
    );
  }

  AppBar appBar() {
    return AppBar(
      actionsPadding: EdgeInsets.only(right: 10),
      leading: IconButton(onPressed: () {}, icon: Icon(Icons.menu)),
      title: Text('Flow', style: TextStyle(fontWeight: FontWeight.bold)),
      actions: [CircleAvatar(child: Icon(Icons.person_2_outlined))],
      foregroundColor: Colors.blue,
    );
  }
}
