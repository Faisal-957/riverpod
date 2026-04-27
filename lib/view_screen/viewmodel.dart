import 'package:counter_riverpod/view_screen/model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

class TodoViewModel extends StateNotifier<List<TodoItem>> {
  TodoViewModel() : super([]);

  void addtodo(String title, String description) {
    if (title.isEmpty || description.isEmpty) {
      return;
    }
    state = [...state, TodoItem(title, description)];
  }

  void deleteTodo(int index) {
    state = [...state..removeAt(index)];
  }
}
