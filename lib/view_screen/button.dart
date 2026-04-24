import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

class ColorChangePage extends ConsumerWidget {
  ColorChangePage({super.key});
  final colorProvider = StateProvider<Color>((ref) {
    return Colors.red;
  });
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final color = ref.watch(colorProvider);

    return Scaffold(
      //backgroundColor: color,
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: color),
          onPressed: () {
            ref.read(colorProvider.notifier).state = color == Colors.red
                ? Colors.red
                : Colors.blue;
          },
          child: const Text(
            "Change Color",
            style: TextStyle(color: Color(0xFFFFFFFF)),
          ),
        ),
      ),
    );
  }
}
