import 'package:counter_riverpod/todoapp/model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

class TodoViewmodel extends StateNotifier<List<Todomodel>> {
  TodoViewmodel() : super([]);
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  void addTodo(Todomodel todo) {
    if (titleController.text.isEmpty || descriptionController.text.isEmpty) {
      return;
    }
    state = [...state, todo];
    titleController.clear();
    descriptionController.clear();
  }

  void deleteTodo(int index) {
    state = state.where((todo) => state.indexOf(todo) != index).toList();
  }
}
