import '../models/task.dart';
import '../core/error_handler.dart';

// Контракт: что экран обязан уметь делать
abstract class TaskViewContract {
  void showLoading();
  void hideLoading();
  void updateTasks(List<Task> tasks);
  void showError(String msg);
}

class TaskPresenter {
  final TaskViewContract _view;
  List<Task> _tasks = [];

  TaskPresenter(this._view);

  // Бизнес-логика load (вынесена из UI)
  Future<void> load() async {
    _view.showLoading();
    try {
      await Future.delayed(const Duration(seconds: 1));
      _tasks = [Task(id: '2', title: 'Изучить MVP')];
      _view.updateTasks(_tasks);
    } catch (e) {
      _view.showError(ErrorHandler.getHumanMessage(e));
    } finally {
      _view.hideLoading();
    }
  }

  // Бизнес-логика add
  void add(String title) {
    _tasks.add(Task(id: DateTime.now().toString(), title: title));
    _view.updateTasks(_tasks);
  }
}