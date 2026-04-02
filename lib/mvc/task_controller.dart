// lib/mvc/task_controller.dart
import 'package:flutter/material.dart';
import '../models/task.dart';
import '../core/error_handler.dart';

class TaskController extends ChangeNotifier {
  List<Task> tasks = [];
  bool isLoading = false;

  Future<void> loadTasks() async {
    isLoading = true;
    notifyListeners();
    try {
      await Future.delayed(const Duration(seconds: 1)); 
      tasks = [Task(id: '1', title: 'Изучить MVC')];
    } catch (e) {
      // Здесь можно добавить поле error и вывести в UI
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void addTask(String title) {
    if (title.isEmpty) return;
    tasks.add(Task(id: DateTime.now().toString(), title: title));
    notifyListeners();
  }
}