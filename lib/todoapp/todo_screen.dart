import 'package:counter_riverpod/todoapp/todo_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Todoview extends ConsumerWidget {
  const Todoview({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pop(context);
        },
        child: const Icon(Icons.add),
      ),
      appBar: AppBar(title: const Text("Todo App")),
      body: Expanded(
        child: ListView.builder(
          itemCount: ref.watch(todoListProvider).length,
          itemBuilder: (context, index) {
            return Card(
              child: ListTile(
                title: Text(ref.watch(todoListProvider)[index].title),
                subtitle: Text(ref.watch(todoListProvider)[index].description),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    ref.read(todoListProvider.notifier).deleteTodo(index);
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
