import 'package:flutter/material.dart';
import 'task_presenter.dart';
import '../models/task.dart';

class TaskMvpScreen extends StatefulWidget {
  const TaskMvpScreen({super.key});
  @override
  State<TaskMvpScreen> createState() => _TaskMvpScreenState();
}

class _TaskMvpScreenState extends State<TaskMvpScreen> implements TaskViewContract {
  late TaskPresenter _presenter;
  List<Task> _tasks = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _presenter = TaskPresenter(this);
    _presenter.load();
  }

  @override
  void showLoading() => setState(() => _isLoading = true);
  @override
  void hideLoading() => setState(() => _isLoading = false);
  @override
  void updateTasks(List<Task> tasks) => setState(() => _tasks = tasks);
  @override
  void showError(String msg) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo MVP')),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : ListView.builder(
            itemCount: _tasks.length,
            itemBuilder: (context, i) => ListTile(title: Text(_tasks[i].title)),
          ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _presenter.add('Новая задача MVP'),
        child: const Icon(Icons.add),
      ),
    );
  }
}