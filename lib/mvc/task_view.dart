import 'package:flutter/material.dart';
import 'task_controller.dart';
import '../core/error_handler.dart';

class TaskMvcScreen extends StatefulWidget {
  const TaskMvcScreen({super.key});
  @override
  State<TaskMvcScreen> createState() => _TaskMvcScreenState();
}

class _TaskMvcScreenState extends State<TaskMvcScreen> {
  final _controller = TaskController();

  @override
  void initState() {
    super.initState();
    _controller.loadTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo MVC')),
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          if (_controller.isLoading) return const Center(child: CircularProgressIndicator());
          
          return ListView.builder(
            itemCount: _controller.tasks.length,
            itemBuilder: (context, i) {
              final task = _controller.tasks[i];
              return ListTile(title: Text(task.title));
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _controller.addTask('Новая задача MVC'),
        child: const Icon(Icons.add),
      ),
    );
  }
}