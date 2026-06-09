import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:slide_to_act/slide_to_act.dart';
import 'package:todo_app/providers/todo_provider.dart';

class SlideToActWidget extends StatelessWidget {
  const SlideToActWidget({
    super.key,
    required this.category,
    required this.title,
  });

  final TextEditingController title;
  final TextEditingController category;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Builder(
      builder: (context) {
        final GlobalKey<SlideActionState> key = GlobalKey();
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: SlideAction(
            textColor: theme.textTheme.labelLarge?.color ?? Colors.black,
            innerColor: theme.colorScheme.onPrimary,
            outerColor: theme.colorScheme.primary,
            sliderButtonIcon: const Icon(
              Icons.arrow_forward,
              color: Colors.black,
            ),
            key: key,
            onSubmit: () {
              Future.delayed(
                const Duration(seconds: 1),
                () => key.currentState!.reset(),
              );

              context.read<TodoProvider>().addTask(title.text, category.text);

              Navigator.pop(context);
              return null;
            },
          ),
        );
      },
    );
  }
}
