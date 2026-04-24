import 'package:counter_riverpod/todoapp/model.dart';
import 'package:counter_riverpod/todoapp/todo_screen.dart';
import 'package:counter_riverpod/todoapp/todo_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final todoListProvider = StateNotifierProvider<TodoViewmodel, List<Todomodel>>((
  ref,
) {
  return TodoViewmodel();
});

class TodoScreen extends ConsumerWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text("Todo App")),
      body: Column(
        children: [
          TextField(
            controller: ref.read(todoListProvider.notifier).titleController,
            decoration: InputDecoration(
              hintText: "Enter Todo",
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
          ),
          TextFormField(
            controller: ref
                .read(todoListProvider.notifier)
                .descriptionController,
            decoration: InputDecoration(
              hintText: "description",
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Todoview()),
              );

              ref
                  .read(todoListProvider.notifier)
                  .addTodo(
                    Todomodel(
                      title: ref
                          .read(todoListProvider.notifier)
                          .titleController
                          .text,
                      description: ref
                          .read(todoListProvider.notifier)
                          .descriptionController
                          .text,
                    ),
                  );
            },
            child: const Text("Add Todo"),
          ),
        ],
      ),
    );
  }
}
