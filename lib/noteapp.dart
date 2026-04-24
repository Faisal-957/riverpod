import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

/// MODEL
class Note {
  final String title;

  Note({required this.title});
}

/// PROVIDER
final notesProvider = StateProvider<List<Note>>((ref) => []);

/// TEXT CONTROLLER PROVIDER
final noteControllerProvider = Provider<TextEditingController>((ref) {
  final controller = TextEditingController();

  ref.onDispose(() {
    controller.dispose();
  });

  return controller;
});

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: NotePage());
  }
}

class NotePage extends ConsumerWidget {
  NotePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notes = ref.watch(notesProvider);
    final controller = ref.watch(noteControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Riverpod Note App")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// TEXTFIELD
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: "Enter note",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            /// ADD BUTTON
            ElevatedButton(
              onPressed: () {
                if (controller.text.isEmpty) return;

                final currentNotes = ref.read(notesProvider);

                ref.read(notesProvider.notifier).state = [
                  ...currentNotes,
                  Note(title: controller.text),
                ];

                controller.clear();
              },
              child: const Text("Add Note"),
            ),

            const SizedBox(height: 20),

            /// NOTES LIST
            Expanded(
              child: ListView.builder(
                itemCount: notes.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(notes[index].title),

                      /// DELETE
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),

                        onPressed: () {
                          final updatedList = [...notes];

                          updatedList.removeAt(index);

                          ref.read(notesProvider.notifier).state = updatedList;
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
