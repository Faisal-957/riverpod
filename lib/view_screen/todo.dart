import 'package:counter_riverpod/view_screen/model.dart';
import 'package:counter_riverpod/view_screen/viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final todoProvider = StateNotifierProvider<TodoViewModel, List<TodoItem>>(
  (ref) => TodoViewModel(),
);

class Todo extends ConsumerWidget {
  const Todo({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();
    final todoList = ref.watch(todoProvider);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        title: Text('Todo App'),
      ),
      body: Column(
        children: [
          TextFormField(
            controller: titleController,
            decoration: InputDecoration(hintText: 'Title'),
          ),
          TextFormField(
            controller: descriptionController,
            decoration: InputDecoration(hintText: ' Description'),
          ),
          ElevatedButton(
            onPressed: () {
              ref
                  .read(todoProvider.notifier)
                  .addtodo(titleController.text, descriptionController.text);
              titleController.clear();
              descriptionController.clear();
            },

            child: Text('Add Todo'),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: todoList.length,

              itemBuilder: (context, index) {
                final todo = todoList[index];
                return Card(
                  child: ListTile(
                    title: Text(todo.title),
                    subtitle: Text(todo.description),
                    trailing: IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () {
                        ref.read(todoProvider.notifier).deleteTodo(index);
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
