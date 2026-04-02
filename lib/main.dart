import 'package:flutter/material.dart';
import 'mvc/task_view.dart';
import 'mvp/task_view.dart';

void main() {
  runApp(const ArchitectureApp());
}

class ArchitectureApp extends StatelessWidget {
  const ArchitectureApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MVC vs MVP Study',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SelectionScreen(),
    );
  }
}

class SelectionScreen extends StatelessWidget {
  const SelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Выбери архитектуру')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TaskMvcScreen()),
                );
              },
              child: const Text('Открыть MVC версию'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TaskMvpScreen()),
                );
              },
              child: const Text('Открыть MVP версию'),
            ),
          ],
        ),
      ),
    );
  }
}