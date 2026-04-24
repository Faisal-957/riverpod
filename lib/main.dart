import 'package:counter_riverpod/noteapp.dart';
import 'package:counter_riverpod/todoapp/todo_ui.dart';
import 'package:counter_riverpod/view_screen/button.dart';
import 'package:counter_riverpod/view_screen/homepage.dart';
import 'package:counter_riverpod/view_screen/todo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: NotePage());
  }
}
