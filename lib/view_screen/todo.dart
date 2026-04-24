// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_riverpod/legacy.dart';

// final todoProvider = StateProvider<List<String>>((ref) => []);

// class TodoScreen extends ConsumerWidget {
//   TodoScreen({super.key});

//   final TextEditingController controller = TextEditingController();

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final todos = ref.watch(todoProvider);

//     return Scaffold(
//       appBar: AppBar(title: const Text("Todo App")),

//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(10),
//             child: TextField(
//               controller: controller,
//               decoration: const InputDecoration(
//                 hintText: "Enter Todo",
//                 border: OutlineInputBorder(),
//               ),
//             ),
//           ),

//           ElevatedButton(
//             onPressed: () {
//               ref.read(todoProvider.notifier).state = [
//                 ...todos,
//                 controller.text,
//               ];

//               controller.clear();
//             },

//             child: const Text("Add Todo"),
//           ),

//           Expanded(
//             child: ListView.builder(
//               itemCount: todos.length,

//               itemBuilder: (context, index) {
//                 return ListTile(title: Text(todos[index]));
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
